From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:01:29 +0000
Message-ID: <477797.rc2675757927@nixpkgs.nixlore.dev>
In-Reply-To: <477797.rc2675580018@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.rc2675580018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675757927
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  m4,
> +  libX11,
> +  autoconf,
> +  automake,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation rec {

> The only reason I don't comment on that for Python modules is that buildPythonApplication/etc still don't support finalAttrs iirc

Actually, support for this has [recently been merged](https://github.com/NixOS/nixpkgs/pull/271387)

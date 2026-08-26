From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npb: init at 1.0.0
Date: Wed, 26 Aug 2026 12:51:03 +0000
Message-ID: <556676.rc3862873924@nixpkgs.nixlore.dev>
In-Reply-To: <556676.rc3861459230@nixpkgs.nixlore.dev>
References: <556676@nixpkgs.nixlore.dev> <556676.rc3861459230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556676#discussion_r3862873924
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  buildCanExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "npb";
> +  version = "1.0.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

not worth a round trip IMO, this is easily cleaned up with treewides

From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sview: 20_08 -> 26_02
Date: Thu, 19 Mar 2026 17:30:28 +0000
Message-ID: <490725.rc2961606306@nixpkgs.nixlore.dev>
In-Reply-To: <490725.rc2956519523@nixpkgs.nixlore.dev>
References: <490725@nixpkgs.nixlore.dev> <490725.rc2956519523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490725#discussion_r2961606306
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -33,17 +39,32 @@ stdenv.mkDerivation rec {
> [...]
>      libGL
> +    libx11
> +    libxext
>      libxpm
> +    libxrandr
>      openal
> +    openvr
> +    zenity

Or do you mean that `--prefix PATH : "${zenity}/bin"` in `wrapProgram` will add it automatically as dependency, and so it is unnecessary to add it to buildInputs?

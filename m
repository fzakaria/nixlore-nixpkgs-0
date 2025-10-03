From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Atuin-Desktop to Nix Packages
Date: Fri, 03 Oct 2025 05:28:58 +0000
Message-ID: <448104.rc2400832564@nixpkgs.nixlore.dev>
In-Reply-To: <448104.r3297473519@nixpkgs.nixlore.dev>
References: <448104@nixpkgs.nixlore.dev> <448104.r3297473519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448104#discussion_r2400832564
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package..nix b/pkgs/by-name/at/atuin-desktop/package..nix
> @@ -0,0 +1,128 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "atuin-desktop";
> +  version = "0.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/atuinsh/desktop/releases/download/v0.1.0/Atuin_Desktop_0.1.0_amd64.deb";

You should reference `${version}` from above to minimize repeating yourself.

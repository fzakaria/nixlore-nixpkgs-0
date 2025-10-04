From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sat, 04 Oct 2025 03:49:05 +0000
Message-ID: <448422.rc2403713356@nixpkgs.nixlore.dev>
In-Reply-To: <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.patch.d34bcc2b5891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2403713356
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "atuin-desktop";
> +  version = "0.1.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/atuinsh/desktop/releases/download/v${version}/Atuin_Desktop_${version}_amd64.deb";
> +    sha256 = "sha256:6d30da5ee205d26ebaa062e5dd1c8f35702c194f38af21bb51fe07086c037e0f";

Can you use a SRI-hash? 
```suggestion
    hash = "sha256-...";
```

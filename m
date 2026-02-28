From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 19:46:36 +0000
Message-ID: <495100.rc2867814275@nixpkgs.nixlore.dev>
In-Reply-To: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r2867814275
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "polymath";
> +  version = "1.4.0.7";
> +
> +  src = fetchurl {
> +    url = "https://fluxkeyboard.com/updates/polymath/linux/deb/polymath_${version}_amd64.deb";
> +    sha256 = "1182c14ddf6bd2cdc1c66e06cbcc1b08d4b4772b972c8d63b7aada4b3acfff4d";

```suggestion
    hash = "";
```
use a sri hash

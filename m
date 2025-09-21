From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 21 Sep 2025 11:01:43 +0000
Message-ID: <440972.rc2366176960@nixpkgs.nixlore.dev>
In-Reply-To: <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.patch.a9181be3786c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2366176960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  # with fetchurl
> +  #
> +  # curl -L -H "Accept: */*" -H "Accept-Encoding: identity" -H "Connection: Keep-Alive" \
> +  #   http://static.tibia.com/download/tibia.x64.tar.gz -o tibia.tar.gz
> +  src = requireFile {
> +    name = "tibia.x64.tar.gz";
> +    url = "https://www.tibia.com/account/?subtopic=downloadclient";
> +    sha256 = "cd159f932c29cab647c7f02f967f7a766ea0e65bf13878da3e8adcaba6cb5250";

```suggestion
    hash = "";
```
use sri hash

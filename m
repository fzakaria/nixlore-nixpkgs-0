From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autopush-rs.services.{autoconnect,authoendpoint}: rename package attribute
Date: Sun, 12 Jul 2026 07:14:48 +0000
Message-ID: <540974.rc3565855629@nixpkgs.nixlore.dev>
In-Reply-To: <540974.patch.6095460439dc@nixpkgs.nixlore.dev>
References: <540974@nixpkgs.nixlore.dev> <540974.patch.6095460439dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540974#discussion_r3565855629
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
> @@ -15,8 +15,8 @@ in
>  {
>    _class = "service";
>    options = {
> -    package = lib.mkPackageOption pkgs "autopush-rs.out" { };

".out" is the default so no need to specify it.

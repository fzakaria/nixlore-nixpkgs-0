From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epkowa: modernize plugin definition
Date: Fri, 03 Oct 2025 21:41:56 +0000
Message-ID: <448329.rc2403430295@nixpkgs.nixlore.dev>
In-Reply-To: <448329.patch.68759de8c2de@nixpkgs.nixlore.dev>
References: <448329@nixpkgs.nixlore.dev> <448329.patch.68759de8c2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448329#discussion_r2403430295
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
> @@ -46,10 +46,10 @@ let
>          # version.
>          # NOTE: Don't forget to update the webarchive link too!
>          urls = [
> -          "https://download2.ebz.epson.net/iscan/plugin/perfection-v330/rpm/x64/iscan-perfection-v330-bundle-${version}.x64.rpm.tar.gz"
> -          "https://web.archive.org/web/https://download2.ebz.epson.net/iscan/plugin/perfection-v330/rpm/x64/iscan-perfection-v330-bundle-${version}.x64.rpm.tar.gz"
> +          "https://download2.ebz.epson.net/iscan/plugin/perfection-v330/rpm/x64/iscan-perfection-v330-bundle-${finalAttrs.version}.x64.rpm.tar.gz"
> +          "https://web.archive.org/web/https://download2.ebz.epson.net/iscan/plugin/perfection-v330/rpm/x64/iscan-perfection-v330-bundle-${finalAttrs.version}.x64.rpm.tar.gz"

while I see why you are doing this this is quite silly for a driver that will likely never be updated.

From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:13:48 +0000
Message-ID: <505127.rc3279319181@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279319181
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
> @@ -20,8 +20,9 @@ buildGoModule rec {
>    meta = {
>      description = "Prometheus exporter for Zyxel GS1200 switches";
>      homepage = "https://github.com/robinelfrink/gs1200-exporter";
> -    license = lib.licenses.asl20; # adjust to your LICENSE
> +    license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ DerGrumpf ];
>      mainProgram = "gs1200-exporter";
> +    platforms = lib.platforms.all;

buildGoModule sets a correct platforms attribute by default. (And lib.platforms.all is wrong)

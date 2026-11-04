From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: forward URLs from desktop entries
Date: Wed, 04 Nov 2026 18:47:32 +0000
Message-ID: <582842.rc4471801901@nixpkgs.nixlore.dev>
In-Reply-To: <582842.rc4471281046@nixpkgs.nixlore.dev>
References: <582842@nixpkgs.nixlore.dev> <582842.rc4471281046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582842#discussion_r4471801901
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
> @@ -285,7 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    desktopItem = makeDesktopItem {
>      name = pname;
> -    exec = binaryName;
> +    exec = "${binaryName} %U";

done!

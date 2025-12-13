From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin4: init at 1.2.1-dc05e3ea
Date: Sat, 13 Dec 2025 15:33:22 +0000
Message-ID: <455311.rc2616371472@nixpkgs.nixlore.dev>
In-Reply-To: <455311.rc2616362675@nixpkgs.nixlore.dev>
References: <455311@nixpkgs.nixlore.dev> <455311.rc2616362675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455311#discussion_r2616371472
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  autoPatchelfHook,
> +}:
> +stdenv.mkDerivation {
> +  pname = "odin4";
> +  version = "1.2.1-dc05e3ea";
> +
> +  src = fetchzip {
> +    url = "https://web.archive.org/web/20230225072710if_/https://forum.xda-developers.com/attachments/odin-zip.5629297/";

The thread is located here: https://xdaforums.com/t/official-samsung-odin-v4-1-2-1-dc05e3ea-for-linux.4453423/

The file originates from a torrent which is why I chose to download it from archive.org.

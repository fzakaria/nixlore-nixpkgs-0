From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] systemd: v257.9 -> v258
Date: Wed, 06 Aug 2025 21:23:42 +0000
Message-ID: <427968.rc2258339458@nixpkgs.nixlore.dev>
In-Reply-To: <427968.patch.506887da0945@nixpkgs.nixlore.dev>
References: <427968@nixpkgs.nixlore.dev> <427968.patch.506887da0945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427968#discussion_r2258339458
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -197,7 +197,7 @@ assert withBootloader -> withEfi;
>  let
>    wantCurl = withRemote || withImportd;
>  
> -  version = "257.7";
> +  version = "258-rc1";

[v258-rc2](https://github.com/systemd/systemd/releases/tag/v258-rc2) is out!

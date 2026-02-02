From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox3: migrate package and override to by-name
Date: Mon, 02 Feb 2026 09:20:54 +0000
Message-ID: <485152.rc2753352917@nixpkgs.nixlore.dev>
In-Reply-To: <485152.patch.3ba9dd07793c@nixpkgs.nixlore.dev>
References: <485152@nixpkgs.nixlore.dev> <485152.patch.3ba9dd07793c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485152#discussion_r2753352917
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox3/package.nix b/pkgs/by-name/wi/winbox3/package.nix
> @@ -5,7 +5,7 @@
>    copyDesktopItems,
>    makeDesktopItem,
>    makeBinaryWrapper,
> -  wine,
> +  wineWowPackages,
>  }:
>  
>  let

the comment might be outdated; there is no "above"

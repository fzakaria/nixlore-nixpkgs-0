From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 19 Nov 2025 12:09:47 +0000
Message-ID: <460892.rc2541740167@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2540920758@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2540920758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2541740167
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,14 +1,16 @@
> [...]
> -  atomicparsley,
> -  pandoc,
>    installShellFiles,
> +  pandoc,
> +  rtmpdump,
>    atomicparsleySupport ? true,
>    ffmpegSupport ? true,
> +  javascriptSupport ? true,

According to Forbes, "YouTube is responsible for 16% of global internet traffic"

https://www.forbes.com/sites/katharinabuchholz/2025/04/25/youtube-responsible-for-16-of-global-internet-traffic

According to statista, YouTube accounts for 73.51% of global desktop traffic in the "TV, movies, and streaming websites" category.

https://www.statista.com/statistics/1456889/worldwide-market-shares-of-selected-real-estate-websites

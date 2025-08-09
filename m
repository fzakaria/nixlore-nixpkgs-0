From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent: use free torrent file for tests
Date: Sat, 09 Aug 2025 09:55:57 +0000
Message-ID: <432091.rc2264638509@nixpkgs.nixlore.dev>
In-Reply-To: <432091.rc2264073113@nixpkgs.nixlore.dev>
References: <432091@nixpkgs.nixlore.dev> <432091.rc2264073113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432091#discussion_r2264638509
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -1,47 +1,58 @@
> [...]
> -    {
> -      spdxID = "CC SAMPLING+ 1.0 Deed";
> -      fullName = "Sampling Plus 1.0 Generic";
> -      url = "https://creativecommons.org/licenses/sampling+/1.0/";
> -      free = true; # no use in advertisement
> -    }
> -  ];
> +  sintel.meta = {

Internet Archive hosts many public domain files and supports download via torrents. [This one](https://archive.org/details/GreenWheatFieldsAuvers-NGA) is just 5.3 MiB.

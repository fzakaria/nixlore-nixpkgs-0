From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.distutils-cfg: drop
Date: Mon, 25 Aug 2025 16:25:18 +0000
Message-ID: <436576.rc2298554445@nixpkgs.nixlore.dev>
In-Reply-To: <436576.rc2298463288@nixpkgs.nixlore.dev>
References: <436576@nixpkgs.nixlore.dev> <436576.rc2298463288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436576#discussion_r2298554445
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -186,6 +186,7 @@ mapAliases ({
>    dictpath = pathable; # added 2023-01-28
>    diff_cover = diff-cover; # added 2021-07-02
>    discogs_client = discogs-client; # added 2021-07-02
> +  distutils-cfg = throw "'distutils-cfg' had beem removed since it was removed Nov 2015"; # added 2025-08-24

Yeah, it never existed for users that came on the [Dingo release](https://nixos.org/manual/nixos/stable/release-notes#sec-release-15.09) onwards :sweat_smile:

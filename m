From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: drop
Date: Wed, 25 Feb 2026 19:59:09 +0000
Message-ID: <493796.rc2855129362@nixpkgs.nixlore.dev>
In-Reply-To: <493796.rc2850745138@nixpkgs.nixlore.dev>
References: <493796@nixpkgs.nixlore.dev> <493796.rc2850745138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493796#discussion_r2855129362
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -885,6 +885,7 @@ mapAliases {
>    hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
>    harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
>    helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
> +  helvum = throw "'helvum' has been removed as it was unmaintained upstream and relied on a vulnerable dependency"; # Added 2026-02-24

From what I can see, these 2 warnings aren't vulnerabilities.

From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Mon, 29 Jun 2026 03:48:11 +0000
Message-ID: <526560.rc3489216568@nixpkgs.nixlore.dev>
In-Reply-To: <526560.rc3486917040@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.rc3486917040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3489216568
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -15,6 +16,12 @@ assert lib.assertOneOf "databaseType" databaseType [
>    "pg"
>  ];
>  
> +assert lib.assertOneOf "edition" edition [
> +  "enterprise"

I don't know how the cache system actually works, but my assumption is that it only caches what's in this repo, in which case it would only cache the oss edition as that's what I set as the default for that input.

Side note: Do either one of you know somebody we can ping to actually merge this? :sweat_smile:

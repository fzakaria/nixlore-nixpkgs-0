From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Tue, 30 Jun 2026 04:32:39 +0000
Message-ID: <526560.rc3496171484@nixpkgs.nixlore.dev>
In-Reply-To: <526560.rc3486917040@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.rc3486917040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3496171484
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

I'm seeking clarification here - proprietary code is not getting built in this PR, only if they ask for enterprise edition. Does this mean you want the license to be marked as unfree if they are specifying enterprise/saas edition?

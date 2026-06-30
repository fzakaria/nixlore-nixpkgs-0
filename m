From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Tue, 30 Jun 2026 05:20:56 +0000
Message-ID: <526560.rc3496355835@nixpkgs.nixlore.dev>
In-Reply-To: <526560.rc3486917040@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.rc3486917040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3496355835
X-GitHub-Login: SigmaSquadron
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

Yes, as the proprietary version of Pangolin includes both FOSS and unfree code.

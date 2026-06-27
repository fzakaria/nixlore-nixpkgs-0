From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Sat, 27 Jun 2026 22:38:26 +0000
Message-ID: <526560.rc3486917040@nixpkgs.nixlore.dev>
In-Reply-To: <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev> <526560.patch.fac55aa3ba58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#discussion_r3486917040
X-GitHub-Login: water-sucks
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

actually wait; the enterprise and saas editions are unfree so i believe it is required that we switch on this, and make sure that the license is set to unfree in those cases such that we do not cache unfree versions.

don't want licensing issues to bite us later ;}

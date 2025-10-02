From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Thu, 02 Oct 2025 17:56:14 +0000
Message-ID: <448018.rc2399622718@nixpkgs.nixlore.dev>
In-Reply-To: <448018.patch.61d9ae8c00ef@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev> <448018.patch.61d9ae8c00ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#discussion_r2399622718
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17230,6 +17230,11 @@
>      github = "mohe2015";
>      githubId = 13287984;
>    };
> +  moinakb001 = {
> +    name = "Moinak Bhattacharyya";
> +    github = "moinakb001";
> +    githubId = 3363259;
> +  };

maintainer addition must be a separate commit (within this PR! don't open a new one) that _precedes_ the newly added content

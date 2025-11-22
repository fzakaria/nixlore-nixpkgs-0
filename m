From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Maintainers: Add myself as a potential maintainer.
Date: Sat, 22 Nov 2025 10:02:47 +0000
Message-ID: <463919.rc2552833852@nixpkgs.nixlore.dev>
In-Reply-To: <463919.rc2551943925@nixpkgs.nixlore.dev>
References: <463919@nixpkgs.nixlore.dev> <463919.rc2551943925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463919#discussion_r2552833852
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6409,6 +6409,12 @@
>      github = "dietmarw";
>      githubId = 9332;
>    };
> +  Dietr1ch = {

No need to worry about sorting it manually; just run `nix fmt`. `keep-sorted` will sort the file for you, and the CI will pass.

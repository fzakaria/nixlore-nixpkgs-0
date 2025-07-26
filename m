From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talculate: init at 0.2.0
Date: Sat, 26 Jul 2025 05:46:06 +0000
Message-ID: <428421.rc2232587532@nixpkgs.nixlore.dev>
In-Reply-To: <428421.patch.a2775e5604f4@nixpkgs.nixlore.dev>
References: <428421@nixpkgs.nixlore.dev> <428421.patch.a2775e5604f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428421#discussion_r2232587532
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2,18 +2,18 @@
> [...]
> -     matrix = "@user:example.org";
> -     github = "GithubUsername";
> -     githubId = your-github-id;
> +   # Optional, but at least one of email, matrix or githubId must be given
> +   email = "address@example.org";
> +   matrix = "@user:example.org";
> +   github = "GithubUsername";
> +   githubId = your-github-id;

Ight, that's messy, please revert these hunks

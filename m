From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:42:49 +0000
Message-ID: <428076.rc2265224377@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265011956@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265011956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265224377
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -14,6 +14,9 @@
> 
> +- `nixVersions.nix_2_3` has been dropped because it was insecure and unmaintained.
> +  The minimum version of Nix required to evaluate Nixpkgs has been raised from 2.3 to 2.18.

Split the release notes entry into two.

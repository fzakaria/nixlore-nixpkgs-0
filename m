From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.7.0 -> 26.8.0
Date: Mon, 03 Aug 2026 19:38:21 +0000
Message-ID: <548885.rc3707144916@nixpkgs.nixlore.dev>
In-Reply-To: <548885.rc3706952206@nixpkgs.nixlore.dev>
References: <548885@nixpkgs.nixlore.dev> <548885.rc3706952206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548885#discussion_r3707144916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/fix-yarnrc.patch b/pkgs/by-name/ac/actual-server/fix-yarnrc.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/.yarnrc.yml
> +@@ -6,11 +6,12 @@ enableTransparentWorkspaces: false
> + 
> + nodeLinker: node-modules
> + 
> +-yarnPath: .yarn/releases/yarn-4.17.1.cjs
> ++approvedGitRepositories:
> ++  - "**"

Looks like we don't.

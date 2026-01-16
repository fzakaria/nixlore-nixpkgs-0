From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/mercury: handle team with external membership
Date: Fri, 16 Jan 2026 19:04:33 +0000
Message-ID: <478845.rc2699649910@nixpkgs.nixlore.dev>
In-Reply-To: <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
References: <478845@nixpkgs.nixlore.dev> <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478845#discussion_r2699649910
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -69,7 +69,6 @@ buildGoModule (finalAttrs: {
>      homepage = "https://www.github.com/temporalio/tcld";
>      changelog = "https://github.com/temporalio/tcld/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    teams = [ lib.teams.mercury ];

this should be jkachmar

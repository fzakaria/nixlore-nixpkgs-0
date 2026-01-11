From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/serokell: handle team with external membership
Date: Sun, 11 Jan 2026 16:00:58 +0000
Message-ID: <478855.rc2679794305@nixpkgs.nixlore.dev>
In-Reply-To: <478855.patch.ee3d4da1063f@nixpkgs.nixlore.dev>
References: <478855@nixpkgs.nixlore.dev> <478855.patch.ee3d4da1063f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478855#discussion_r2679794305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
> @@ -16,8 +16,6 @@ let
>      makeTest {
>        name = "oci-containers-${backend}";
>  
> -      meta.maintainers = lib.teams.serokell.members ++ (with lib.maintainers; [ benley ]);

That change was unintended, will only remove the team here, not the individual maintainer.

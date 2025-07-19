From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: turn off NUMA support in 18beta2 as well
Date: Sat, 19 Jul 2025 09:39:42 +0000
Message-ID: <426617.rc2217258390@nixpkgs.nixlore.dev>
In-Reply-To: <426617.patch.cf0661c6f3ce@nixpkgs.nixlore.dev>
References: <426617@nixpkgs.nixlore.dev> <426617.patch.cf0661c6f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426617#discussion_r2217258390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -106,7 +106,8 @@ let
>          # ERROR:  invalid NUMA node id outside of allowed range [0, 0]: 1

Let's update the `beta1` in the line above to `beta2`, though.

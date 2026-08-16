From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Sun, 16 Aug 2026 17:31:20 +0000
Message-ID: <451958.rc3792358989@nixpkgs.nixlore.dev>
In-Reply-To: <451958.rc3692722286@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.rc3692722286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3792358989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -467,6 +468,8 @@ in
>              }:
>              {
>                options = {
> +                enable = lib.mkEnableOption "this policy";

We should at least do a release notes entry for this.

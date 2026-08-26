From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Wed, 26 Aug 2026 15:14:20 +0000
Message-ID: <451958.rc3864193909@nixpkgs.nixlore.dev>
In-Reply-To: <451958.rc3692722286@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.rc3692722286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3864193909
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -467,6 +468,8 @@ in
>              }:
>              {
>                options = {
> +                enable = lib.mkEnableOption "this policy";

> We should at least do a release notes entry for this.

Sorry for the delay, I just pushed the release notes to `#sec-release-26.11-incompatibilities` since the module no longer behaves the same way for older configurations

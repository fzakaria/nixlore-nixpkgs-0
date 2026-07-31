From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/neo4j: add ssl.policies.<name>.enable
Date: Fri, 31 Jul 2026 21:43:36 +0000
Message-ID: <451958.rc3693533837@nixpkgs.nixlore.dev>
In-Reply-To: <451958.rc3692722286@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev> <451958.rc3692722286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958#discussion_r3693533837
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

I don't know what would work best here, so we'll have to see; I don't have anything against it personally. So if you think it's really better, I can change it

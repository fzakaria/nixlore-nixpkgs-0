From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: Make working directory configurable, and writable
Date: Fri, 29 Aug 2025 10:55:56 +0000
Message-ID: <437607.rc2309860100@nixpkgs.nixlore.dev>
In-Reply-To: <437607.patch.928fe6e4d2ec@nixpkgs.nixlore.dev>
References: <437607@nixpkgs.nixlore.dev> <437607.patch.928fe6e4d2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437607#discussion_r2309860100
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -171,7 +177,8 @@ in
>  
>            wants = [ "network-online.target" ];
>            requires =
> -            lib.optional cfg.database.createLocally "postgresql.target"

I think besides the formatting issue, the postgresql target should not be removed

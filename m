From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 22:57:32 +0000
Message-ID: <446307.rc2628911918@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2624688144@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2624688144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2628911918
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -706,10 +706,6 @@ in
> [...]
>              LockPersonality = true;
>              RemoveIPC = true;
> -            ReadWritePaths = [
> -              rootDir
> -              confDir
> -            ];
>              ProtectSystem = "strict";
>              PrivateUsers = true;

Ok, after reading https://github.com/NixOS/nixpkgs/pull/446307#pullrequestreview-3584901238 I'll remove this line.

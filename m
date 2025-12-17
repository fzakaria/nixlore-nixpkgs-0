From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 22:51:34 +0000
Message-ID: <446307.rc2628900825@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2624688144@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2624688144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2628900825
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

So if I understand you correctly: By removing this line, you should be able to get logs through systemd again, right?

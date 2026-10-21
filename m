From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Wed, 21 Oct 2026 11:50:34 +0000
Message-ID: <568349.rc4336423603@nixpkgs.nixlore.dev>
In-Reply-To: <568349.rc4316797784@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev> <568349.rc4316797784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#discussion_r4336423603
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1447,6 +1457,30 @@ in
> [...]
> +            ];
> +            startLimitIntervalSec = 60;
> +            startLimitBurst = 20;
> +            serviceConfig = {
> +              Type = "simple";
> +              User = "nextcloud";
> +              ExecStart = "${lib.getExe occ} taskprocessing:worker -v";
> +              Restart = "always";

I changed it. Just a mistake

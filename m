From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screego: apply systemd hardening
Date: Tue, 01 Sep 2026 13:26:17 +0000
Message-ID: <550508.rc3904554550@nixpkgs.nixlore.dev>
In-Reply-To: <550508.rc3900955280@nixpkgs.nixlore.dev>
References: <550508@nixpkgs.nixlore.dev> <550508.rc3900955280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550508#discussion_r3904554550
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/screego.nix b/nixos/modules/services/web-apps/screego.nix
> @@ -90,6 +90,47 @@ in
> [...]
> +          CapabilityBoundingSet = [ "" ];
> +          DevicePolicy = "closed";
> +          LockPersonality = true;
> +          NoNewPrivileges = true;
> +          PrivateDevices = true;
> +          PrivateTmp = true;
> +          PrivateUsers = true;
> +          ProtectSystem = "full";

It shouldn't, and in my limited testing it didn't

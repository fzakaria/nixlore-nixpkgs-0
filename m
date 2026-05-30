From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stump: init at 0.1.5, nixos/stump: init module, nixos/tests/stump: init tests
Date: Sat, 30 May 2026 18:36:32 +0000
Message-ID: <525889.rc3329139931@nixpkgs.nixlore.dev>
In-Reply-To: <525889.rc3328822919@nixpkgs.nixlore.dev>
References: <525889@nixpkgs.nixlore.dev> <525889.rc3328822919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525889#discussion_r3329139931
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stump.nix b/nixos/modules/services/web-apps/stump.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    configLocation = mkOption {
> +      type = types.path;
> +      default = "/var/lib/stump";
> +      description = "Directory used to store the database and configuration files. If it is not the default, the directory has to be created manually such that the stump user is able to read and write to it.";
> +    };
> +
> +    environment = mkOption {

No, this would just be confusing, they are environment variables even if they happen to configure the software

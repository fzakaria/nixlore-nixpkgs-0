From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 05:46:49 +0000
Message-ID: <479934.rc2689046472@nixpkgs.nixlore.dev>
In-Reply-To: <479934.patch.a939c13d898c@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev> <479934.patch.a939c13d898c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#discussion_r2689046472
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -566,6 +566,7 @@ mapAliases {
>    easyloggingpp = throw "easyloggingpp has been removed, as it is deprecated upstream and does not build with CMake 4"; # Added 2025-09-17
>    EBTKS = throw "'EBTKS' has been renamed to/replaced by 'ebtks'"; # Converted to throw 2025-10-27
>    ec2-utils = throw "'ec2-utils' has been renamed to/replaced by 'amazon-ec2-utils'"; # Converted to throw 2025-10-27
> +  ecryptfs = throw "ecryptfs has been removed due to lack of maintenance."; # Added 2026-01-14

Non-blocking: We should direct users towards `fscrypt`, `gocryptfs` and `cryfs`.

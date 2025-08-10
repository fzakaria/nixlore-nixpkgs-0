From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:00:12 +0000
Message-ID: <432529.rc2265438835@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.fa1c5161517f@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.fa1c5161517f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265438835
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/fileBackup.nix b/nixos/modules/contracts/fileBackup.nix
> @@ -0,0 +1,212 @@
> [...]
> +        type = path;
> +      };
> +
> +      options.backupService = mkOption {
> +        description = ''
> +          Name of service backing up the database.
> +
> +          This script can be ran manually to backup the database:

```suggestion
          This script can be ran manually to back up the database:
```
verb

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:16:18 +0000
Message-ID: <432529.rc2265445787@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.a8bc69d82775@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.a8bc69d82775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265445787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/streamingBackup.nix b/nixos/modules/contracts/streamingBackup.nix
> @@ -0,0 +1,184 @@
> [...]
> +        backupName = mkOption {
> +          description = "Name of the backup in the repository.";
> +          type = str;
> +          example = "postgresql.sql";
> +        };
> +
> +        backupCmd = mkOption {
> +          description = "Command that produces the database dump on stdout.";

```suggestion
          description = "A bash command that produces the database dump on stdout.";
```

From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: drop
Date: Sat, 08 Nov 2025 07:13:42 +0000
Message-ID: <459679.rc2506345167@nixpkgs.nixlore.dev>
In-Reply-To: <459679.patch.fea46bdb0aff@nixpkgs.nixlore.dev>
References: <459679@nixpkgs.nixlore.dev> <459679.patch.fea46bdb0aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459679#discussion_r2506345167
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1426,6 +1426,7 @@ mapAliases {
>    springLobby = throw "springLobby has been removed, as it had been broken since 2023"; # Added 2025-09-16
>    sqlbag = throw "sqlbag has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
>    ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
> +  stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-09-08

```suggestion
  stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: drop
Date: Mon, 27 Apr 2026 13:19:53 +0000
Message-ID: <514015.rc3147574123@nixpkgs.nixlore.dev>
In-Reply-To: <514015.patch.ba7dc0c550f6@nixpkgs.nixlore.dev>
References: <514015@nixpkgs.nixlore.dev> <514015.patch.ba7dc0c550f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514015#discussion_r3147574123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -217,7 +217,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
>  
>  - [GLPI-Agent](https://github.com/glpi-project/glpi-agent), GLPI Agent. Available as [services.glpiAgent](#opt-services.glpiAgent.enable).
>  
> -- [pgBackRest](https://pgbackrest.org), a reliable backup and restore solution for PostgreSQL. Available as [services.pgbackrest](#opt-services.pgbackrest.enable).
> +- [pgBackRest](https://pgbackrest.org), a reliable backup and restore solution for PostgreSQL. dropped in NixOS version 26.05.

```suggestion
- [pgBackRest](https://pgbackrest.org), a reliable backup and restore solution for PostgreSQL. Dropped in NixOS version 26.05.
```

From: "CommandMC" <CommandMC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sun, 10 Aug 2025 15:35:29 +0000
Message-ID: <432183.rc2265334316@nixpkgs.nixlore.dev>
In-Reply-To: <432183.patch.dae6e7c82a5f@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.patch.dae6e7c82a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2265334316
X-GitHub-Login: CommandMC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -15,6 +15,8 @@
>    legendary-heroic,
>    nile,
>    comet-gog,
> +  galaxy-dummy-service,
> +  heroic-epic-integration,

Note: Heroic (at least the latest release) depends on v0.3, seems like this would make it use v0.4

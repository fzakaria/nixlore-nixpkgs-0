From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 00:03:04 +0000
Message-ID: <590151.rc4622564155@nixpkgs.nixlore.dev>
In-Reply-To: <590151.patch.f3cc4daf80e7@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev> <590151.patch.f3cc4daf80e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#discussion_r4622564155
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -359,13 +359,39 @@ in
> [...]
> +
> +          Thus it is recommended to keep this option disabled, keeping the protection.
> +
> +          However, on machines where the mentioned situations are unlikely,
> +          you may enable this option to avoid failing boots after having used
> +          the pool on another machine and forgotten `zpool export`, such as
> +          on headless servers whose boot you may sometimes need to fix by
> +          mounting their root filesystems on another server.

I don't think we should have any text recommending using this
```suggestion
```

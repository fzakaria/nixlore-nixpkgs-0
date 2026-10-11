From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: document that root is always a trusted user
Date: Sun, 11 Oct 2026 16:16:28 +0000
Message-ID: <568009.rc4242275432@nixpkgs.nixlore.dev>
In-Reply-To: <568009.patch.e43154012064@nixpkgs.nixlore.dev>
References: <568009@nixpkgs.nixlore.dev> <568009.patch.e43154012064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568009#discussion_r4242275432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -358,7 +357,7 @@ in
>                  can also specify groups by prefixing them with
>                  `@`; for instance,
>                  `@wheel` means all users in the wheel
> -                group.
> +                group. `root` is always included.

```suggestion
                group.
                `root` is included as a regular definition, so you do not have to repeat it.
                Furthermore, `root` normally bypasses the daemon.
```

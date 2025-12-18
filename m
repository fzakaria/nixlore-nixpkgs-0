From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Thu, 18 Dec 2025 23:29:17 +0000
Message-ID: <468244.rc2633001214@nixpkgs.nixlore.dev>
In-Reply-To: <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2633001214
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -6,6 +6,8 @@
>    nixosTests,
>    versionCheckHook,
>    nix-update-script,
> +  git,

Nit: I personally would have picked `gitMinimal` over `git` because of size and `nixos/gitea-actions-runner` module defaults.

https://github.com/NixOS/nixpkgs/blob/1874d1a13934688436e2de139d0ccad35eaefcc8/pkgs/top-level/all-packages.nix#L1167-L1173

```suggestion
  gitMinimal,
```

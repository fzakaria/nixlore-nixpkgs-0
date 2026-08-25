From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Tue, 25 Aug 2026 23:20:11 +0000
Message-ID: <552774.rc3858323875@nixpkgs.nixlore.dev>
In-Reply-To: <552774.patch.97ec03a35edd@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.patch.97ec03a35edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3858323875
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-store.nix b/nixos/tests/qemu-vm-store.nix
> @@ -51,17 +51,17 @@
>        sharedReadOnly.fail(build_derivation)
>        imageReadOnly.fail(build_derivation)
>  
> -    # Checking whether the fs type is 9P is just a proxy to test whether the
> +    # Checking whether the fs type is virtiofs is just a proxy to test whether the
>      # Nix Store is shared. If we switch to a different technology (e.g.
>      # virtiofs) for sharing, we need to adjust these tests.

```suggestion
   # Nix Store is shared. If we switch to a different technology for
   # sharing, we need to adjust these tests.
```

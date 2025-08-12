From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:56:51 +0000
Message-ID: <433154.rc2271385451@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271385451
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
> @@ -0,0 +1,66 @@
> [...]
> +## Invariants
> +
> +For now, this does not try to replace all uses of activationScripts. For the
> +first iteration it only tries to offer an alternative to the prepare-root in
> +the systemd initrd.
> +
> +Never intends to improve or replace scripted initrd. The future of NixOS is
> +systemd in the initrd.

```suggestion
It never intends to improve or replace scripted initrd.
Scripted initrd is being phased out, supporting it is out of scope.
```

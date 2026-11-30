From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: resolve modprobe through its store path
Date: Mon, 30 Nov 2026 20:33:56 +0000
Message-ID: <594853.rc4745116914@nixpkgs.nixlore.dev>
In-Reply-To: <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
References: <594853@nixpkgs.nixlore.dev> <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594853#discussion_r4745116914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/swraid-stage2.nix b/nixos/tests/swraid-stage2.nix
> @@ -0,0 +1,68 @@
> [...]
> +    {
> +      virtualisation = {
> +        emptyDiskImages = [
> +          256
> +          256
> +        ];
> +
> +        # Keep the root disk on virtio and attach the data disks through SCSI.

Why is that necessary? Just so we can exclude the drivers from the initrd?

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 06:40:18 +0000
Message-ID: <494608.rc2862805639@nixpkgs.nixlore.dev>
In-Reply-To: <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
References: <494608@nixpkgs.nixlore.dev> <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494608#discussion_r2862805639
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # Debug interactively with:
> +  # - nix run .#nixosTests.repath-studio.driverInteractive -L
> +  # - start_all()/run_tests()
> +  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
> +  interactive.sshBackdoor.enable = true;
> +
> +  testScript =
> +    { nodes, ... }:

This line can be removed and reduce indent of the block.


```suggestion
```

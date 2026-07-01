From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 17:00:14 +0000
Message-ID: <537429.rc3507755497@nixpkgs.nixlore.dev>
In-Reply-To: <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507755497
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/binfmt-magics.nix b/nixos/lib/binfmt-magics.nix
> @@ -95,11 +95,11 @@
> [...]
>      magicOrExtension = ''\x00asm'';
>      mask = ''\xff\xff\xff\xff'';
>    };
> -  wasm64-wasi = {
> +  wasm64-wasip1 = {
>      magicOrExtension = ''\x00asm'';
>      mask = ''\xff\xff\xff\xff'';
>    };

I guess we could add aliases for these too, although it might not be important enough to.

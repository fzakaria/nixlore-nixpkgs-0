From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 16:58:18 +0000
Message-ID: <537429.rc3507745161@nixpkgs.nixlore.dev>
In-Reply-To: <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.patch.629b4ee09394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507745161
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -601,7 +601,7 @@ rec {
>          execFormat = elf;
>          families = { };
>        };
> -      wasi = {
> +      wasip1 = {
>          execFormat = wasm;
>          families = { };
>        };

Perhaps we ought to have a family for WASI, as with BSD and Darwin. Then `lib.systems.inspect.isWasi` can use that, and will work with newer WASI versions.

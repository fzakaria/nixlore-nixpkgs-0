From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:42:19 +0000
Message-ID: <559742.rc4115369921@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115369921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,6 +80,71 @@ in
> [...]
> +              };
> +              hash = lib.mkOption {
> +                type = lib.types.str;
> +                example = lib.fakeHash;
> +                description = ''
> +                  The SRI hash of the model file. Generate it with `nix-prefetch-url <url>`,
> +                  or set this to `lib.fakeHash` and build once:
> +                  the resulting error message reports the actual hash to replace it with.

```suggestion
                  The SRI hash of the model file. Generate it with `nix-prefetch-url <url>`,
                  or set this to `lib.fakeHash`, build once and copy the hash from the error message.
```

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anchor: 0.31.1 -> 1.0.0
Date: Fri, 03 Apr 2026 20:52:47 +0000
Message-ID: <506378.rc3034346643@nixpkgs.nixlore.dev>
In-Reply-To: <506378.patch.8edb50ea73b3@nixpkgs.nixlore.dev>
References: <506378@nixpkgs.nixlore.dev> <506378.patch.8edb50ea73b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506378#discussion_r3034346643
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
> @@ -6,17 +6,29 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "coral-xyz";
> +    owner = "solana-foundation";
>      repo = "anchor";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-pvD0v4y7DilqCrhT8iQnAj5kBxGQVqNvObJUBzFLqzA=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-+VCY7By3Xh71opOSY+/xXd9LmsmYq0SstwKOfrI9KKU=";

```
error: hash mismatch in fixed-output derivation '/nix/store/if4cabv2hf3gs5dkdshvczwrr5k87aq0-source.drv':
         specified: sha256-+VCY7By3Xh71opOSY+/xXd9LmsmYq0SstwKOfrI9KKU=
            got:    sha256-Y5452JSBAH+GkAJ57cDjup3vyMzPac+xvNAE+W81Ong=
```

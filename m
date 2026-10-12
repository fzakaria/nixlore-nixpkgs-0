From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Mon, 12 Oct 2026 16:25:06 +0000
Message-ID: <568738.rc4250211216@nixpkgs.nixlore.dev>
In-Reply-To: <568738.rc4245896585@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.rc4245896585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4250211216
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -97,11 +80,56 @@ let
> [...]
> +    if patch == [ ] then
> +      [ ]
> +    else
> +      let
> +        # We only expect a single patch.
> +        # TODO warn if there's more than one patch.
> +        p = builtins.head patch;
> +      in

Looks good to me, applied. Thanks!

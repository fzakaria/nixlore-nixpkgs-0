From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 09 Jun 2026 21:00:23 +0000
Message-ID: <526979.rc3383817293@nixpkgs.nixlore.dev>
In-Reply-To: <526979.patch.cddc80baa34b@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev> <526979.patch.cddc80baa34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#discussion_r3383817293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -1,31 +1,65 @@
> [...]
> +  nativeBuildInputs =
> +    (with python3Packages; [
> +      pythonRelaxDepsHook
> +    ])
> +    ++ lib.optionals withGui [
> +      wrapGAppsHook4
> +      gobject-introspection
> +    ];

```suggestion
    ];

```

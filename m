From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 6.4.0 -> 6.4.2
Date: Thu, 22 Oct 2026 03:18:25 +0000
Message-ID: <577150.rc4344215272@nixpkgs.nixlore.dev>
In-Reply-To: <577150.rc4344072564@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev> <577150.rc4344072564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150#discussion_r4344215272
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    swiftpm
> +  ];
> +
> +  postInstall =
> +    # Put the plugin server at the expected location.
> +    ''
> +      declare -a supportedPlugins=(
> +        FoundationModels

I left the Preview macros out because the comments at https://github.com/xtool-org/OpenAppleMacros/blob/main/Sources/PreviewsMacros/Macros.swift indicated most of the macros were just stubs, and we also have the `darwin.xcode-macros` package if you need the full macros. If what’s implemented is useful, they can be added in a new PR (since that commit was from https://github.com/NixOS/nixpkgs/pull/574002).

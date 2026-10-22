From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 6.4.0 -> 6.4.2
Date: Thu, 22 Oct 2026 02:48:43 +0000
Message-ID: <577150.rc4344072564@nixpkgs.nixlore.dev>
In-Reply-To: <577150@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150#discussion_r4344072564
X-GitHub-Login: ap-1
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

```suggestion
        FoundationModels
        Previews
```
I think this might need Previews too? Without it, `#Preview` seems to fail with "plugin for module 'PreviewsMacros' not found".

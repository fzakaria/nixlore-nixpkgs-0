From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martin: replace prebuilt maplibre-native
Date: Fri, 27 Nov 2026 18:11:28 +0000
Message-ID: <594241.rc4722514853@nixpkgs.nixlore.dev>
In-Reply-To: <594241.patch.48b4a6eede65@nixpkgs.nixlore.dev>
References: <594241@nixpkgs.nixlore.dev> <594241.patch.48b4a6eede65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594241#discussion_r4722514853
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
> @@ -157,13 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      binaryNativeCode # maplibre-native
> -      fromSource
> -    ];
> -    platforms = [
> -      "aarch64-linux"
> -      "x86_64-linux"
> -    ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```
It's default.

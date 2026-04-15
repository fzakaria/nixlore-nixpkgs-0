From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter-unwrapped: 3.1.3 -> 3.2.0
Date: Wed, 15 Apr 2026 17:53:35 +0000
Message-ID: <509981.rc3088404237@nixpkgs.nixlore.dev>
In-Reply-To: <509981.patch.a28a00c85ec9@nixpkgs.nixlore.dev>
References: <509981@nixpkgs.nixlore.dev> <509981.patch.a28a00c85ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509981#discussion_r3088404237
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
> @@ -30,6 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Server that interfaces tree-sitter with kakoune";
>      mainProgram = "kak-tree-sitter";
>      license = with lib.licenses; [ bsd3 ];
> -    maintainers = with lib.maintainers; [ lelgenio ];
> +    maintainers = with lib.maintainers; [
> +      erikeah
> +      lelgenio
> +    ];

separate commit please.

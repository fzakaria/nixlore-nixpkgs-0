From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-cli: adopt, add updateScript
Date: Tue, 04 Nov 2025 03:20:22 +0000
Message-ID: <458289.rc2488533402@nixpkgs.nixlore.dev>
In-Reply-To: <458289.patch.d7896d5ebde3@nixpkgs.nixlore.dev>
References: <458289@nixpkgs.nixlore.dev> <458289.patch.d7896d5ebde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458289#discussion_r2488533402
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regex-cli/package.nix b/pkgs/by-name/re/regex-cli/package.nix
> @@ -23,6 +26,6 @@ rustPlatform.buildRustPackage rec {
>        asl20
>        mit
>      ];
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ mdaniels5757 ];

I suggest we also remove `meta = with lib;` before this change.

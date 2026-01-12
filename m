From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: add meta.mainProgram
Date: Mon, 12 Jan 2026 00:37:37 +0000
Message-ID: <478896.rc2680600230@nixpkgs.nixlore.dev>
In-Reply-To: <478896.rc2680562369@nixpkgs.nixlore.dev>
References: <478896@nixpkgs.nixlore.dev> <478896.rc2680562369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478896#discussion_r2680600230
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impala/package.nix b/pkgs/by-name/im/impala/package.nix
> @@ -25,5 +25,6 @@ rustPlatform.buildRustPackage rec {
>        nydragon
>        bridgesense
>      ];
> +    mainProgram = finalAttrs.pname;

i didnt know that thats an anti pattern

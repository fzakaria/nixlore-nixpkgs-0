From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: add meta.mainProgram
Date: Mon, 12 Jan 2026 00:03:01 +0000
Message-ID: <478896.rc2680562369@nixpkgs.nixlore.dev>
In-Reply-To: <478896.patch.2e3d2c1b0b77@nixpkgs.nixlore.dev>
References: <478896@nixpkgs.nixlore.dev> <478896.patch.2e3d2c1b0b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478896#discussion_r2680562369
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impala/package.nix b/pkgs/by-name/im/impala/package.nix
> @@ -25,5 +25,6 @@ rustPlatform.buildRustPackage rec {
>        nydragon
>        bridgesense
>      ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "impala";
```
https://github.com/NixOS/nixpkgs/issues/277994

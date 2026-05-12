From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundry: 1.5.1 -> 1.7.0
Date: Tue, 12 May 2026 18:23:37 +0000
Message-ID: <519307.rc3228812210@nixpkgs.nixlore.dev>
In-Reply-To: <519307.rc3228777207@nixpkgs.nixlore.dev>
References: <519307@nixpkgs.nixlore.dev> <519307.rc3228777207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519307#discussion_r3228812210
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -5,25 +5,33 @@
> [...]
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "foundry";
> -  version = "1.5.1";
> +  version = "1.7.0";
> +
> +  __structuredAttrs = true;

Here's where I read about new packages https://github.com/NixOS/nixpkgs/blob/c1829b74d8b9875605d8a9fbd0d7bb815f6f69ed/doc/stdenv/stdenv.chapter.md?plain=1#L529

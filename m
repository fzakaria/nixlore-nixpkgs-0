From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.1 -> 0.11.4
Date: Thu, 11 Jun 2026 06:34:01 +0000
Message-ID: <529982.rc3393786420@nixpkgs.nixlore.dev>
In-Reply-To: <529982.rc3393521124@nixpkgs.nixlore.dev>
References: <529982@nixpkgs.nixlore.dev> <529982.rc3393521124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529982#discussion_r3393786420
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -115,9 +117,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pname = "tauri-plugin-turso";
>      version = finalAttrs.version;
>      src = "${finalAttrs.src}/apps/readest-app/src-tauri/plugins/tauri-plugin-turso";
> -    pnpm = pnpm_10;
> +    pnpm = pnpm_11;
>      fetcherVersion = 3;
> -    hash = "sha256-Jf/UaEaLUg/v9ZRInBCEfkDY4d6nwyAIegCMKZe0iAQ=";
> +    hash = "sha256-NEnZYXN83zYkkIJ5ZjzPqaaee+GE5jYGNGcaxzY9ae8=";

can confirm

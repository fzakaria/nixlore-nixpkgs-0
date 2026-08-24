From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: 3.8.3 -> 3.9.6
Date: Mon, 24 Aug 2026 08:18:54 +0000
Message-ID: <555896.rc3841736397@nixpkgs.nixlore.dev>
In-Reply-To: <555896.rc3841385196@nixpkgs.nixlore.dev>
References: <555896@nixpkgs.nixlore.dev> <555896.rc3841385196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555896#discussion_r3841736397
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch b/pkgs/by-name/pr/prettier/pnpm-lock_prettier-oxc-wasm-parser.patch
> @@ -1,61 +1,72 @@
> [...]
>  +++ ./pnpm-lock.yaml	2026-05-11 12:52:25
> -@@ -0,0 +1,59 @@
> +@@ -0,0 +1,70 @@
>  +lockfileVersion: '9.0'
>  +
> ++settings:
> ++  autoInstallPeers: true
> ++  excludeLinksFromLockfile: false

It got inserted automatically when I ran `pnpm install` to generate the lockfile. Removed

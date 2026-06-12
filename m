From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Fri, 12 Jun 2026 12:46:20 +0000
Message-ID: <528786.rc3403424655@nixpkgs.nixlore.dev>
In-Reply-To: <528786.rc3391856082@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.rc3391856082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3403424655
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -52,19 +52,7 @@ in
>        pnpm-fixup-state-db' =
>          if pnpm.nodejs-slim or null != null then

https://github.com/NixOS/nixpkgs/pull/531027

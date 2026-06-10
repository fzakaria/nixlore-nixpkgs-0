From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm-fixup-state-db: make it depend on nodejs-slim
Date: Wed, 10 Jun 2026 22:12:10 +0000
Message-ID: <528786.rc3391856082@nixpkgs.nixlore.dev>
In-Reply-To: <528786.patch.3f318e99f1b9@nixpkgs.nixlore.dev>
References: <528786@nixpkgs.nixlore.dev> <528786.patch.3f318e99f1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528786#discussion_r3391856082
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -52,19 +52,7 @@ in
>        pnpm-fixup-state-db' =
>          if pnpm.nodejs-slim or null != null then

Not related to this PR as it was introduced in 921251820708a876752a4aa1f1f3e7b808e61ac2, but when would `nodejs-slim` not exist or be `null` on`pnpm`? It seems redundant.

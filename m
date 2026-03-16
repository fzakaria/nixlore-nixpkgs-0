From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: 3.1.9 -> 3.2.0
Date: Mon, 16 Mar 2026 03:45:23 +0000
Message-ID: <500277.rc2937993269@nixpkgs.nixlore.dev>
In-Reply-To: <500277.rc2937936778@nixpkgs.nixlore.dev>
References: <500277@nixpkgs.nixlore.dev> <500277.rc2937936778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500277#discussion_r2937993269
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -58,20 +58,9 @@ python3Packages.buildPythonApplication rec {
>      python-slugify
>      lxml
>      gerbonara
> +    resvg-wasi

it ships a `wasm` version of `resvg` in https://github.com/jaseg/gerbolyze/commit/48ecde46981198d4110fbd6f815f7bd907146c35. Without this provided, it would fail to build. We could force to remove it, but i dont know what consequences it could have on the package

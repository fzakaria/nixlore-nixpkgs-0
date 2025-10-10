From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 11:22:27 +0000
Message-ID: <450285.rc2419552945@nixpkgs.nixlore.dev>
In-Reply-To: <450285.rc2418976659@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.rc2418976659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2419552945
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -12,7 +12,7 @@
>    python3,
>    rustc,
>    versionCheckHook,
> -  wasm-bindgen-cli_0_2_92,
> +  wasm-bindgen-cli,

> Why is wasm-bindgen-cli an exception and we are keeping multiple versions in tree? Although I understand that having to patch the applications that depend on wasm-bindgen-cli every time it is updated, can create a maintenance burden.

Because most packages are not guaranteed to break all dependents when they are updated.

> Another question that might be off topic, there's a packaged called teleport that has 3 versions. Each one is using a different version of wasm-bindgen-cli. Can we investigate to see if it's necessary to keep every version of teleport?

That's a question for the maintainers.

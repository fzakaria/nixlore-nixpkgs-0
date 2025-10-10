From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 08:50:51 +0000
Message-ID: <450285.rc2418976659@nixpkgs.nixlore.dev>
In-Reply-To: <450285.patch.f7a6455cc39f@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.patch.f7a6455cc39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2418976659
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

Should probably still be an explicit version given it'll break next time we update.

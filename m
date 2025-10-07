From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Tue, 07 Oct 2025 15:58:31 +0000
Message-ID: <443183.rc2411126493@nixpkgs.nixlore.dev>
In-Reply-To: <443183.patch.aedca5665992@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev> <443183.patch.aedca5665992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#discussion_r2411126493
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wasm-bindgen-cli/default.nix b/pkgs/build-support/wasm-bindgen-cli/default.nix
> @@ -38,13 +38,16 @@ rustPlatform.buildRustPackage {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    homepage = "https://rustwasm.github.io/docs/wasm-bindgen/";
> +    homepage = "wasm-bindgen.github.io/wasm-bindgen/";

```suggestion
    homepage = "https://wasm-bindgen.github.io/wasm-bindgen/";
```

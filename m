From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauthy: init at 0.33.4
Date: Tue, 13 Jan 2026 23:31:30 +0000
Message-ID: <479769.rc2688446143@nixpkgs.nixlore.dev>
In-Reply-To: <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
References: <479769@nixpkgs.nixlore.dev> <479769.patch.43ad34a7d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479769#discussion_r2688446143
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    inherit version src cargoDeps;
> +    pname = "${pname}-wasm-modules";
> +
> +    nativeBuildInputs = [
> +      wasm-pack
> +      wasm-bindgen-cli_0_2_106
> +      binaryen
> +      lld

This should avoid the need to set `HOME`.
```suggestion
      writableTmpDirAsHomeHook
```

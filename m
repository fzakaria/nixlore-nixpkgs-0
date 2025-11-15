From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xiaomi-cloud-tokens-extractor: init at 1.4.0
Date: Sat, 15 Nov 2025 05:21:59 +0000
Message-ID: <440592.rc2529588587@nixpkgs.nixlore.dev>
In-Reply-To: <440592.patch.0c893cb64411@nixpkgs.nixlore.dev>
References: <440592@nixpkgs.nixlore.dev> <440592.patch.0c893cb64411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440592#discussion_r2529588587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix b/pkgs/by-name/xi/xiaomi-cloud-tokens-extractor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    patchShebangs token_extractor.py
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp token_extractor.py "$out/bin/"

```suggestion
    install -Dt "$out/bin" token_extractor.py
```

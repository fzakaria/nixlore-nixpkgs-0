From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neowall: init at 0.4.2
Date: Sun, 07 Dec 2025 02:33:05 +0000
Message-ID: <468526.rc2595821524@nixpkgs.nixlore.dev>
In-Reply-To: <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
References: <468526@nixpkgs.nixlore.dev> <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468526#discussion_r2595821524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      install -Dm644 "$f" "$out/share/neowall/shaders/$(basename $f)"
> +    done
> +    install -Dm644 LICENSE $out/share/licenses/neowall/LICENSE
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/1ay1/neowall/releases/tag/${src.tag}";
```

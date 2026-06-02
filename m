From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epifaster: init at 1.0
Date: Tue, 02 Jun 2026 23:48:59 +0000
Message-ID: <526465.rc3345111785@nixpkgs.nixlore.dev>
In-Reply-To: <526465.patch.779d7973306c@nixpkgs.nixlore.dev>
References: <526465@nixpkgs.nixlore.dev> <526465.patch.779d7973306c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526465#discussion_r3345111785
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epifaster/package.nix b/pkgs/by-name/ep/epifaster/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    description = "Rewrite and optimization of Epiclang, ~57% faster";
> +    homepage = "https://github.com/EpiSDK/EpiFaster";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lukas-sgx ];
> +    mainProgram = "epiclang";
> +    platforms = lib.platforms.all;

This can be left out to the default with `rustPlatform.buildRustPackage`
```suggestion
```

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Mon, 03 Nov 2025 05:05:59 +0000
Message-ID: <457910.rc2485317807@nixpkgs.nixlore.dev>
In-Reply-To: <457910@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#discussion_r2485317807
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umka/package.nix b/pkgs/by-name/um/umka/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    install -D build/libumka${stdenv.hostPlatform.extensions.sharedLibrary} \
> +      $lib/lib/libumka${stdenv.hostPlatform.extensions.sharedLibrary}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Statically typed embeddable scripting language";

```suggestion
    description = "Statically typed embeddable scripting language";
    homepage = "https://github.com/vtereshkov/umka-lang";
```

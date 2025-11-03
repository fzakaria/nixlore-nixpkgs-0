From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Mon, 03 Nov 2025 14:49:22 +0000
Message-ID: <443828.rc2486748841@nixpkgs.nixlore.dev>
In-Reply-To: <443828.rc2486661198@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.rc2486661198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2486748841
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoHash = "sha256-/UM85Lhq52MFTjczPRuXENPJOQkjiHLWGPPW/VD9kBQ=";
> +
> +  nativeBuildInputs = [
> +    perl
> +  ];
> +
> +  cargoBuildFlags = [

Fine. I removed:

```nix
    mainProgram = "mdbook-tabs";
```

because I don't think one is more important than the other.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Wed, 23 Jul 2025 13:50:39 +0000
Message-ID: <427422.rc2225686424@nixpkgs.nixlore.dev>
In-Reply-To: <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2225686424
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-wcH1Ron5Zx2ypWyaW0z7L9rCanAcosvpPQnP60qbvWQ=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl

```suggestion
```

I guess, or also add `env.OPENSSL_NO_VENDOR = true;`

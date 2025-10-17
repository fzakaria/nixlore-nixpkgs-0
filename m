From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 17 Oct 2025 19:59:35 +0000
Message-ID: <452978.rc2441093654@nixpkgs.nixlore.dev>
In-Reply-To: <452978.patch.c63c673e9988@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.patch.c63c673e9988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2441093654
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mattwparas";
> +    repo = "steel";
> +    rev = "c83d48f657f28017912cc3c1b604c33ab5de0a41";
> +    hash = "sha256-VVrMXpJwcaUTSR6AElkc7Xu8If0/bUzKklOyo87CdLI=";
> +  };
> +
> +  cargoHash = "sha256-CrmQhOfh7SQ5GvBywmYkfU6wMlgZq2x61+T+mIeQ7z4=";

So this will automatically be updated when steel is

```suggestion
  inherit (steel)
    cargoHash
    postPatch
    src
    version
    ;
```

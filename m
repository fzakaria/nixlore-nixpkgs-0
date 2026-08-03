From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Mon, 03 Aug 2026 23:18:40 +0000
Message-ID: <543118.rc3708330225@nixpkgs.nixlore.dev>
In-Reply-To: <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3708330225
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    rev = "5e71a74491dddc231664bbcd6a8cf8a8643918e9";
> +    hash = "sha256-qHikjAG5xuuHquqqKGuiDHXVZSlg/MbNp9JNSAKM/Hs=";
> +  };
> +
> +  zstd-src = fetchFromGitHub {
> +    owner = "facebook";
> +    repo = "zstd";
> +    rev = "v1.5.7";

```suggestion
    tag = "v1.5.7";
```

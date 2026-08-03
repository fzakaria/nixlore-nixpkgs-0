From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Mon, 03 Aug 2026 23:18:58 +0000
Message-ID: <543118.rc3708331301@nixpkgs.nixlore.dev>
In-Reply-To: <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev> <543118.patch.ea0bc2ad8c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#discussion_r3708331301
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jank-lang";
> +    repo = "jank";
> +    rev = "7d185b25dacce7950bf7194830aad90c5b1bb6aa";
> +    hash = "sha256-og8BVjFAQwlS2M9js6+5lk6VMZXLuySH+eC5pLvmA8I=";
> +    fetchSubmodules = true;
> +

```suggestion
```

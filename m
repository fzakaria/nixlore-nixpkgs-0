From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ete: init at 0-unstable-2025-08-17
Date: Mon, 06 Oct 2025 04:09:18 +0000
Message-ID: <448949.rc2404891079@nixpkgs.nixlore.dev>
In-Reply-To: <448949@nixpkgs.nixlore.dev>
References: <448949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448949#discussion_r2404891079
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etevolved/package.nix b/pkgs/by-name/et/etevolved/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  symlinkJoin,
> +  etevolved-assets,
> +  etevolved-unwrapped,
> +  makeBinaryWrapper,
> +}:
> +
> +symlinkJoin {
> +  name = "etevolved";

```suggestion
  pname = "etevolved";
```

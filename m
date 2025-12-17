From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-nippou: init at 4.2.42
Date: Wed, 17 Dec 2025 20:08:45 +0000
Message-ID: <471785.rc2628482937@nixpkgs.nixlore.dev>
In-Reply-To: <471785.patch.bd337f2afa23@nixpkgs.nixlore.dev>
References: <471785@nixpkgs.nixlore.dev> <471785.patch.bd337f2afa23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471785#discussion_r2628482937
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-nippou/package.nix b/pkgs/by-name/gh/gh-nippou/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "gh-nippou";
> +  version = "4.2.42";
> +
> +  src = fetchFromGitHub {
> +    owner = "masutaka";
> +    repo = "github-nippou";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

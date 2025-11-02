From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zatackax: init at 1.1.0
Date: Sun, 02 Nov 2025 07:40:30 +0000
Message-ID: <457599.rc2484282116@nixpkgs.nixlore.dev>
In-Reply-To: <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
References: <457599@nixpkgs.nixlore.dev> <457599.patch.d9430cfe41e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457599#discussion_r2484282116
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zatackax/package.nix b/pkgs/by-name/za/zatackax/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zatackax";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "simenheg";
> +    repo = "zatackax";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
We can use `tag` in `fetchFromGitHub` now.

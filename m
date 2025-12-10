From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlax: init v2.2.0
Date: Wed, 10 Dec 2025 03:41:33 +0000
Message-ID: <469488.rc2605073027@nixpkgs.nixlore.dev>
In-Reply-To: <469488.patch.04ea1f55ed96@nixpkgs.nixlore.dev>
References: <469488@nixpkgs.nixlore.dev> <469488.patch.04ea1f55ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469488#discussion_r2605073027
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hyprlax";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandwichfarm";
> +    repo = "hyprlax";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

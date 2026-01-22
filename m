From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codeowners: init at 0.8.0
Date: Thu, 22 Jan 2026 18:23:56 +0000
Message-ID: <482664.rc2718087203@nixpkgs.nixlore.dev>
In-Reply-To: <482664.patch.69093a95ee0e@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev> <482664.patch.69093a95ee0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664#discussion_r2718087203
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=0.12" "poetry-core" \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
> +  '';
> +
> +  build-system = [
> +    poetry-core
> +    setuptools

```suggestion
```
you may not need setuptools because you're using poetry-core.

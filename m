From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.asap3: init at 3.13.9
Date: Wed, 01 Oct 2025 12:33:15 +0000
Message-ID: <447677.rc2394411454@nixpkgs.nixlore.dev>
In-Reply-To: <447677.patch.e74deccf5cd3@nixpkgs.nixlore.dev>
References: <447677@nixpkgs.nixlore.dev> <447677.patch.e74deccf5cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447677#discussion_r2394411454
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asap3/default.nix b/pkgs/development/python-modules/asap3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "3.13.9";
> +
> +  build-system = [ setuptools ];
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-oi5rr5k1YhtmpHm0sbIlkycqslI/yT99qmQysUfqmmQ=";

```suggestion
    hash = "sha256-oi5rr5k1YhtmpHm0sbIlkycqslI/yT99qmQysUfqmmQ=";
```

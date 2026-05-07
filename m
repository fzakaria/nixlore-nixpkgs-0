From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ovirt-engine-sdk: init at 4.6.3
Date: Thu, 07 May 2026 00:03:40 +0000
Message-ID: <511731.rc3198224333@nixpkgs.nixlore.dev>
In-Reply-To: <511731.patch.e31173c9e13f@nixpkgs.nixlore.dev>
References: <511731@nixpkgs.nixlore.dev> <511731.patch.e31173c9e13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511731#discussion_r3198224333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "4.6.3";
> +  src = fetchPypi {
> +    pname = "ovirt_engine_sdk_python";
> +    inherit version;
> +    hash = "sha256-nPAkJ5K4kQy3st7MOIbbLM/XeVB+Rqwc4qUlcwdf098=";
> +  };
> +
> +  pyproject = true;

```suggestion
  version = "4.6.3";
  pyproject = true;

  src = fetchPypi {
    pname = "ovirt_engine_sdk_python";
    inherit version;
    hash = "sha256-nPAkJ5K4kQy3st7MOIbbLM/XeVB+Rqwc4qUlcwdf098=";
  };
```

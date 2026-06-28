From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oxitest: init at 1.0.0
Date: Sun, 28 Jun 2026 20:49:40 +0000
Message-ID: <536432.rc3488515930@nixpkgs.nixlore.dev>
In-Reply-To: <536432.patch.2ba4e7983332@nixpkgs.nixlore.dev>
References: <536432@nixpkgs.nixlore.dev> <536432.patch.2ba4e7983332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536432#discussion_r3488515930
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oxitest/default.nix b/pkgs/development/python-modules/oxitest/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      repo = "oxitest";
> +      tag = "v${version}";
> +      hash = "sha256-X4xRXqXXsc8bGydHGk3w2j/klL/TXa7tEKt42kHTQGk=";
> +    };
> +
> +    cargoDeps = rustPlatform.fetchCargoVendor {
> +      inherit pname version src;
> +      hash = "sha256-nBEmgsU7WDIsy32UclzwqHz10KAMlQ5htZ3+jgPsUnc=";

`cargoDeps.hash` seems to be wrong, this is what I'm getting for a successful build:

```suggestion
      hash = "sha256-3mAaU5A2DYLy0kfx8Ixnw07yaIy07B2lT/yBmy9mQMc=";
```

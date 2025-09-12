From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Fri, 12 Sep 2025 20:30:58 +0000
Message-ID: <441555.rc2345374228@nixpkgs.nixlore.dev>
In-Reply-To: <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev> <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#discussion_r2345374228
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    python3Packages.setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    python3Packages.javaobj-py3
> +    python3Packages.pycryptodomex
> +    python3Packages.protobuf5
> +    python3Packages.setuptools-scm

one more thing i forgot: setuptools and similar packaging tools aren't (normally?) used as runtime deps. and this package is no exception: https://github.com/ElDavoo/wa-crypt-tools/blob/v0.1.0/pyproject.toml#L15
```suggestion
```

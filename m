From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:01:40 +0000
Message-ID: <525997.rc3378038349@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376810433@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376810433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378038349
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    Version: ${version}
> +  '';
> +  distInfoWheel = writeText "prototext-codec-WHEEL" ''
> +    Wheel-Version: 1.0
> +    Generator: nixpkgs
> +    Root-Is-Purelib: false
> +    Tag: py3-none-any
> +  '';

Fixed. Dropped the WHEEL file entirely — only METADATA is needed for importlib.metadata lookups. This avoids any incorrect platform/python tag claims.

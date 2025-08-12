From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Tue, 12 Aug 2025 04:19:28 +0000
Message-ID: <432987.rc2268536922@nixpkgs.nixlore.dev>
In-Reply-To: <432987.patch.38e97881b023@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.patch.38e97881b023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2268536922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "qrcodegen" ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python3 qrcodegen-demo.py

```suggestion
    ${python.interpreter} qrcodegen-demo.py
```

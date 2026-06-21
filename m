From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 14:38:40 +0000
Message-ID: <533880.rc3448583258@nixpkgs.nixlore.dev>
In-Reply-To: <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3448583258
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    pytest-xdist
> +  ];
> +
> +  dontUseSetuptoolsCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    QT_QPA_PLATFORM=offscreen
> +    ${python3Packages.python.interpreter} test.py || true

```suggestion
    ${python3Packages.python.interpreter} test.py
```

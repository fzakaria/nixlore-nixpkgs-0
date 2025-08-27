From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Wed, 27 Aug 2025 03:49:17 +0000
Message-ID: <437373.rc2302766998@nixpkgs.nixlore.dev>
In-Reply-To: <437373.patch.272467ba0427@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.patch.272467ba0427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2302766998
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "knowit"
> +  ];
> +
> +  meta = {
> +    description = "Know better your media files";
> +    homepage = "https://github.com/ratoaq2/knowit";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ iynaix ];

```suggestion
    maintainers = with lib.maintainers; [ iynaix ];
    mainProgram = "knowit";
```
https://github.com/ratoaq2/knowit/blob/f6f1dd09bd9ce2e5f5ee35d823f05c24c5601234/pyproject.toml#L45-L46

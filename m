From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libressl:_4.3.1_=E2=86=92_4.3.2?=
Date: Sun, 28 Jun 2026 13:30:12 +0000
Message-ID: <533441.rc3487949498@nixpkgs.nixlore.dev>
In-Reply-To: <533441.patch.d0c0d01afc8e@nixpkgs.nixlore.dev>
References: <533441@nixpkgs.nixlore.dev> <533441.patch.d0c0d01afc8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533441#discussion_r3487949498
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
> @@ -151,23 +151,11 @@ in
> [...]
> -        # component, but Nix applies with -p1 by default, so we add it to not
> -        # break compatibility with how other patches must be applied.
> -        decode = "sed 's|^--- |--- a/|; s|^+++ |+++ b/|'";
> -      })
> -    ];
> +    version = "4.3.2";
> +    hash = "sha256-7fAa7iTGXWnmqe/LnUS82mgv+dTzu72V55Th36kIR7U=";
> +    patches = [ ];

```suggestion
```

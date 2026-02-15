From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keyboard: 0.13.5 -> 0.13.5-unstable-2023-01-31
Date: Sun, 15 Feb 2026 17:02:25 +0000
Message-ID: <486739.rc2809707214@nixpkgs.nixlore.dev>
In-Reply-To: <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
References: <486739@nixpkgs.nixlore.dev> <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486739#discussion_r2809707214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
> @@ -4,16 +4,18 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "boppreh";
>      repo = "keyboard";
> -    rev = "v${version}";
> -    hash = "sha256-U4GWhPp28azBE3Jn9xpLxudOKx0PjnYO77EM2HsJ9lM=";
> +    rev = "d232de09bda50ecb5211ebcc59b85bc6da6aaa24";
> +    hash = "sha256-Xk419Zvx9pDgMcaWZn52WD41cFaXXzJlvmPGxaWdR0k=";
>    };

```suggestion
  };
  
  build-system = [
    setuptools
  ];
```

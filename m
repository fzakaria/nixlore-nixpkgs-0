From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aodhclient: 3.10.1 -> 3.11.0, rename from python3Packages.python-aodhclient to match python metadata
Date: Wed, 29 Jul 2026 20:27:14 +0000
Message-ID: <546717.rc3677815276@nixpkgs.nixlore.dev>
In-Reply-To: <546717.patch.67f977d6c079@nixpkgs.nixlore.dev>
References: <546717@nixpkgs.nixlore.dev> <546717.patch.67f977d6c079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546717#discussion_r3677815276
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -549,6 +547,7 @@ mapAliases {
>    pytestcov = throw "'pytestcov' has been renamed to/replaced by 'pytest-cov'"; # Converted to throw 2025-10-29
>    pytestquickcheck = throw "'pytestquickcheck' has been renamed to/replaced by 'pytest-quickcheck'"; # Converted to throw 2025-10-29
>    pytestrunner = throw "'pytestrunner' has been renamed to/replaced by 'pytest-runner'"; # Converted to throw 2025-10-29
> +  python-aodhclient = throw "'python-aodhclient' has been renamed to/replaced by 'aodhclient'"; # added 2026-07-28

Dont use a throw, just alias it!
```suggestion
  python-aodhclient = aodhclient; # added 2026-07-28
```

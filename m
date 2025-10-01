From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.isal: 1.7.2 -> 1.8.0
Date: Wed, 01 Oct 2025 11:16:59 +0000
Message-ID: <446980.rc2394223524@nixpkgs.nixlore.dev>
In-Reply-To: <446980.patch.5c2b3c07b3e8@nixpkgs.nixlore.dev>
References: <446980@nixpkgs.nixlore.dev> <446980.patch.5c2b3c07b3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446980#discussion_r2394223524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isal/default.nix b/pkgs/development/python-modules/isal/default.nix
> @@ -18,25 +17,19 @@
> [...]
> -  version = "1.7.2";
> +  version = "1.8.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "pycompression";
>      repo = "python-isal";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

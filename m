From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymonoprice: init at 0.5
Date: Sun, 27 Jul 2025 06:57:02 +0000
Message-ID: <428764.rc2233795739@nixpkgs.nixlore.dev>
In-Reply-To: <428764.patch.5e84f4cb0f45@nixpkgs.nixlore.dev>
References: <428764@nixpkgs.nixlore.dev> <428764.patch.5e84f4cb0f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428764#discussion_r2233795739
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymonoprice/default.nix b/pkgs/development/python-modules/pymonoprice/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "etsinko";
> +    repo = pname;

```suggestion
    repo = "pymonoprice";
```

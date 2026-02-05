From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 22:58:04 +0000
Message-ID: <487341.rc2771508998@nixpkgs.nixlore.dev>
In-Reply-To: <487341.r3759855371@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.r3759855371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771508998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypcode/default.nix b/pkgs/development/python-modules/pypcode/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "angr";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

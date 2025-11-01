From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-sat: update, more tests, pull from PyPI for r-ryantm updates
Date: Sat, 01 Nov 2025 17:43:27 +0000
Message-ID: <443368.rc2483812866@nixpkgs.nixlore.dev>
In-Reply-To: <443368.patch.b921ac91d154@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev> <443368.patch.b921ac91d154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368#discussion_r2483812866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -1,43 +1,53 @@
> [...]
> +  # See https://github.com/NixOS/nixpkgs/issues/255262
> +  preCheck = ''
> +    rm -r pysat
> +  '';
>  
>    meta = with lib; {
> -    description = "Toolkit to provide interface for various SAT (without optional dependancy py-aiger-cnf)";
> +    description = "A toolkit for SAT-based prototyping in Python (without optional dependencies)";

```suggestion
    description = "Toolkit for SAT-based prototyping in Python (without optional dependencies)";
```

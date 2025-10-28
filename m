From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 12:59:28 +0000
Message-ID: <456442.rc2469488604@nixpkgs.nixlore.dev>
In-Reply-To: <456442.patch.f5ffccaaeb77@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev> <456442.patch.f5ffccaaeb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442#discussion_r2469488604
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
> @@ -2,40 +2,41 @@
> [...]
>  buildPythonPackage rec {
>    pname = "scim2-tester";
> -  version = "0.1.14";
> +  version = "0.2.4";
>  
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

```suggestion
```

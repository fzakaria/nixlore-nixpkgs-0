From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.49.4 -> 0.50.14
Date: Fri, 10 Oct 2025 16:55:22 +0000
Message-ID: <445661.rc2421239422@nixpkgs.nixlore.dev>
In-Reply-To: <445661.patch.f5ec4b277fd5@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev> <445661.patch.f5ec4b277fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661#discussion_r2421239422
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panzi-json-logic/default.nix b/pkgs/development/python-modules/panzi-json-logic/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "panzi-json-logic";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "panzi";
> +    repo = pname;

```suggestion
    repo = "panzi-json-logic";
```

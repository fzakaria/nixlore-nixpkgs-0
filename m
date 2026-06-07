From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chai: drop
Date: Sun, 07 Jun 2026 16:24:32 +0000
Message-ID: <529152.rc3369691550@nixpkgs.nixlore.dev>
In-Reply-To: <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
References: <529152@nixpkgs.nixlore.dev> <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529152#discussion_r3369691550
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
> @@ -22,8 +27,11 @@ buildPythonPackage rec {
>        --replace "assert_equals" "assert_equal"
>    '';
>  
> +  pythonImportsCheck = [ "chai" ];
> +
>    meta = {
> +    homepage = "https://github.com/agoragames/chai";

```suggestion
    homepage = "https://github.com/WB-Games/chai";
```

URL redirects to https://github.com/WB-Games/chai.

It also looks like upstream was archived. And I'm not seeing any note regarding what happened to the project. Its last release was in 2017, see https://pypi.org/project/chai/#history. Have you considered dropping?

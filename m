From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.covdefaults: init at 2.3.0
Date: Sun, 27 Sep 2026 14:51:25 +0000
Message-ID: <567494.rc4115784386@nixpkgs.nixlore.dev>
In-Reply-To: <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
References: <567494@nixpkgs.nixlore.dev> <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567494#discussion_r4115784386
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/covdefaults/default.nix b/pkgs/development/python-modules/covdefaults/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "covdefaults";
> +  version = "2.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "asottile";
> +    repo = pname;

```suggestion
    repo = "covdefaults";
```

nit: usually we don't do this even if the pname matches the repo name, at least for `fetchFromGitHub`

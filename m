From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.covdefaults: init at 2.3.0
Date: Sun, 27 Sep 2026 14:48:43 +0000
Message-ID: <567494.rc4115771422@nixpkgs.nixlore.dev>
In-Reply-To: <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
References: <567494@nixpkgs.nixlore.dev> <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567494#discussion_r4115771422
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/covdefaults/default.nix b/pkgs/development/python-modules/covdefaults/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "covdefaults";
> +  version = "2.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "asottile";
> +    repo = pname;
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

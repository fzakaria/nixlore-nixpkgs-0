From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lunr: init at 0.8.0
Date: Mon, 21 Sep 2026 20:31:07 +0000
Message-ID: <558050.rc4066164155@nixpkgs.nixlore.dev>
In-Reply-To: <558050.patch.5130198bfbe9@nixpkgs.nixlore.dev>
References: <558050@nixpkgs.nixlore.dev> <558050.patch.5130198bfbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558050#discussion_r4066164155
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lunr/default.nix b/pkgs/development/python-modules/lunr/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "lunr";
> +  version = "0.8.0";
> +  pyproject = true;
> +  src = fetchFromGitHub {
> +    owner = "yeraydiazdiaz";
> +    repo = "lunr.py";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Fri, 03 Jul 2026 16:09:40 +0000
Message-ID: <525155.rc3520943146@nixpkgs.nixlore.dev>
In-Reply-To: <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev> <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#discussion_r3520943146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hf-gradio/default.nix b/pkgs/development/python-modules/hf-gradio/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  # The PyPI sdist ships no test suite.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "hf_gradio" ];
> +
> +  meta = {
> +    description = "An extension of the Hugging Face CLI for interacting with Gradio Spaces and Apps";

```suggestion
    description = "Extension of the Hugging Face CLI for interacting with Gradio Spaces and Apps";
```

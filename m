From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistral-inference: init at 1.6.0
Date: Sun, 08 Feb 2026 01:17:58 +0000
Message-ID: <487034.rc2778330633@nixpkgs.nixlore.dev>
In-Reply-To: <487034.patch.e771e3f40c40@nixpkgs.nixlore.dev>
References: <487034@nixpkgs.nixlore.dev> <487034.patch.e771e3f40c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487034#discussion_r2778330633
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistral-inference/default.nix b/pkgs/development/python-modules/mistral-inference/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    requiredSystemFeatures = [ "cuda" ];
> +    doCheck = true;
> +  };
> +
> +  pythonImportsCheck = [ "mistral_inference" ];
> +
> +  meta = {
> +    description = "minimal code to run Mistral models.";

```
meta.description must:

    Be short, just one sentence.
    Be capitalized.
    Not start with the definite or an indefinite article.
    Not start with the package name.
        More generally, it should not refer to the package name.
    Not end with a period (or any punctuation for that matter).
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

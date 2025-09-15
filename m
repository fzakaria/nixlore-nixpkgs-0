From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] euporie: init at 2.8.12
Date: Mon, 15 Sep 2025 08:23:22 +0000
Message-ID: <440551.rc2348228468@nixpkgs.nixlore.dev>
In-Reply-To: <440551.patch.8432ab232e64@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev> <440551.patch.8432ab232e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551#discussion_r2348228468
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatlatex/default.nix b/pkgs/development/python-modules/flatlatex/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "flatlatex"
> +  ];
> +
> +  meta = {
> +    description = "A LaTeX math converter to unicode text";

```suggestion
    description = "LaTeX math converter to unicode text";
```

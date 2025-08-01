From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyglove: init at 0.4.5
Date: Fri, 01 Aug 2025 07:53:13 +0000
Message-ID: <429789.rc2247247342@nixpkgs.nixlore.dev>
In-Reply-To: <429789.patch.5caf74aa01ef@nixpkgs.nixlore.dev>
References: <429789@nixpkgs.nixlore.dev> <429789.patch.5caf74aa01ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429789#discussion_r2247247342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglove/default.nix b/pkgs/development/python-modules/pyglove/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/google/pyglove/releases/tag/${src.tag}";
> +    description = "PyGlove: A library for manipulating Python objects.";

```suggestion
    description = "Library for manipulating Python objects";
```

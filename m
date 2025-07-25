From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-material: 9.6.4 -> 9.6.15
Date: Fri, 25 Jul 2025 18:28:20 +0000
Message-ID: <428049.rc2231770182@nixpkgs.nixlore.dev>
In-Reply-To: <428049.patch.a0739140fd5d@nixpkgs.nixlore.dev>
References: <428049@nixpkgs.nixlore.dev> <428049.patch.a0739140fd5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428049#discussion_r2231770182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backrefs/default.nix b/pkgs/development/python-modules/backrefs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    regex
> +  ];
> +
> +  meta = {
> +    description = "Wrapper around re or regex that adds additional back references";
> +    homepage = "https://github.com/facelessuser/backrefs";

```suggestion
    homepage = "https://github.com/facelessuser/backrefs";
    changelog = "https://github.com/facelessuser/backrefs/releases/tag/${version}";
```

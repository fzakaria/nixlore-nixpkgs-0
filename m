From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uhashring: init at 2.4
Date: Sat, 18 Oct 2025 22:15:29 +0000
Message-ID: <453091.rc2442635702@nixpkgs.nixlore.dev>
In-Reply-To: <453091.patch.65e83db1d8cd@nixpkgs.nixlore.dev>
References: <453091@nixpkgs.nixlore.dev> <453091.patch.65e83db1d8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453091#discussion_r2442635702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uhashring/default.nix b/pkgs/development/python-modules/uhashring/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Full featured consistent hashing python library compatible with ketama";
> +    homepage = "https://github.com/ultrabug/uhashring";
> +    changelog = "https://github.com/ultrabug/uhashring/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/ultrabug/uhashring/blob/${src.tag}/CHANGELOG.md";
```

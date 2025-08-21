From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numato-gpio: init at 0.14.0
Date: Thu, 21 Aug 2025 12:42:39 +0000
Message-ID: <435189.rc2290945560@nixpkgs.nixlore.dev>
In-Reply-To: <435189.patch.e5a5b0de7dad@nixpkgs.nixlore.dev>
References: <435189@nixpkgs.nixlore.dev> <435189.patch.e5a5b0de7dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435189#discussion_r2290945560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numato-gpio/default.nix b/pkgs/development/python-modules/numato-gpio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "sys_tests"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "numato_gpio"
> +  ];
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/clssn/numato-gpio/releases/tag/${src.tag}";
```

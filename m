From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codeowners: init at 0.8.0
Date: Thu, 22 Jan 2026 18:24:33 +0000
Message-ID: <482664.rc2718089156@nixpkgs.nixlore.dev>
In-Reply-To: <482664.patch.69093a95ee0e@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev> <482664.patch.69093a95ee0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664#discussion_r2718089156
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    typing-extensions
> +  ];
> +
> +  nativeCheckInputs = [
> +    pkgs.git

```suggestion
    gitMinimal
```
You can probably just use `gitMinimal` here, depending on the test.

But you definitely should not use `pkgs.git`. use the `git` or `gitMinimal`

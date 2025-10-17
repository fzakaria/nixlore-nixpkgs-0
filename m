From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Fri, 17 Oct 2025 17:34:33 +0000
Message-ID: <452714.rc2440698137@nixpkgs.nixlore.dev>
In-Reply-To: <452714.patch.e48e6e0d6af4@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.patch.e48e6e0d6af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2440698137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pyopen_wakeword"
> +  ];
> +
> +  meta = {
> +    description = "Alternative Python library for openWakeWord";
> +    homepage = "https://github.com/rhasspy/pyopen-wakeword/tree/main";

```suggestion
    homepage = "https://github.com/rhasspy/pyopen-wakeword";
```

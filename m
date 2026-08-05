From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.7.4 -> 2026.8.0
Date: Wed, 05 Aug 2026 21:09:48 +0000
Message-ID: <549606.rc3724050930@nixpkgs.nixlore.dev>
In-Reply-To: <549606.patch.27ffcdcb5593@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev> <549606.patch.27ffcdcb5593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606#discussion_r3724050930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiospinel/default.nix b/pkgs/development/python-modules/aiospinel/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonImportsCheck = [
> +    "aiospinel"
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "An asyncio implementation of the Spinel protocol used to communicate with OpenThread RCPs over a serial connection";

```suggestion
    description = "Asyncio implementation of the Spinel protocol used to communicate with OpenThread RCPs over a serial connection";
```

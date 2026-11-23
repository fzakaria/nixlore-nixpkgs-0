From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiofarmad: init at 0.6.7
Date: Mon, 23 Nov 2026 05:30:14 +0000
Message-ID: <591973.rc4662130287@nixpkgs.nixlore.dev>
In-Reply-To: <591973.patch.f05244d51dc8@nixpkgs.nixlore.dev>
References: <591973@nixpkgs.nixlore.dev> <591973.patch.f05244d51dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591973#discussion_r4662130287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiofarmad/default.nix b/pkgs/development/python-modules/aiofarmad/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "aiofarmad" ];
> +
> +  meta = {
> +    description = "Unofficial asynchronous Python library to interact with the Mijn Farmad Apotheek API";
> +    homepage = "https://github.com/DaanVervacke/aiofarmad";
> +    changelog = "https://github.com/DaanVervacke/aiofarmad/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/DaanVervacke/aiofarmad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```

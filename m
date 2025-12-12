From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mistralai: init at 1.9.11
Date: Fri, 12 Dec 2025 17:06:10 +0000
Message-ID: <470164.rc2614974215@nixpkgs.nixlore.dev>
In-Reply-To: <470164.patch.acedec8ea892@nixpkgs.nixlore.dev>
References: <470164@nixpkgs.nixlore.dev> <470164.patch.acedec8ea892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470164#discussion_r2614974215
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "mistralai" ];
> +
> +  meta = {
> +    description = "Python Client SDK for the Mistral AI API";
> +    homepage = "https://pypi.org/project/mistralai/";

```suggestion
    homepage = "https://github.com/mistralai/client-python";
```

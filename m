From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Mon, 15 Dec 2025 15:53:05 +0000
Message-ID: <456329.rc2619971141@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.05f443368ffe@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.05f443368ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2619971141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    six
> +  ];
> +
> +  pythonImportsCheck = [ "baidubce" ];
> +
> +  meta = {
> +    description = "Baidu Cloud Engine SDK for python";
> +    homepage = "https://pypi.org/project/bce-python-sdk";

```suggestion
    homepage = "https://github.com/baidubce/bce-sdk-python";
```
That site had no information at all

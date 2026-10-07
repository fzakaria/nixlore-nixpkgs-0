From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slskd-api: init at 0.2.4
Date: Wed, 07 Oct 2026 18:27:51 +0000
Message-ID: <565090.rc4210494623@nixpkgs.nixlore.dev>
In-Reply-To: <565090.patch.0de2a917712d@nixpkgs.nixlore.dev>
References: <565090@nixpkgs.nixlore.dev> <565090.patch.0de2a917712d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565090#discussion_r4210494623
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "slskd_api" ];
> +
> +  meta = {
> +    homepage = "https://github.com/bigoulours/slskd-python-api";
> +    description = "Python API client for the Soulseek file sharing network (slskd).";

```suggestion
    description = "Python API client for the Soulseek file sharing network (slskd)";
```

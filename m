From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 11:19:29 +0000
Message-ID: <589464.rc4738420184@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.f32b7d8d99b1@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.f32b7d8d99b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4738420184
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
> @@ -51,10 +51,7 @@ buildPythonPackage (finalAttrs: {
>      "emsutil"
>    ];
>  
> -  # TODO: remove after new release (>0.8.3)
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [ "--version=branch" ];
> -  };
> +  passthru.updateScript = nix-update-script { };

This default is already applied by the python builder.

```suggestion
```

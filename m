From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlever-control: 0.5.48 -> 0.6.0
Date: Thu, 19 Nov 2026 14:37:08 +0000
Message-ID: <589644.rc4630245785@nixpkgs.nixlore.dev>
In-Reply-To: <589644.patch.420e406a21cc@nixpkgs.nixlore.dev>
References: <589644@nixpkgs.nixlore.dev> <589644.patch.420e406a21cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589644#discussion_r4630245785
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ql/qlever-control/package.nix b/pkgs/by-name/ql/qlever-control/package.nix
> @@ -38,6 +43,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "qlever"
>    ];
>  
> +  passthru = {
> +    tests = nixosTests.qlever;
> +    updateScript = nix-update-script { };

This is already set by python builders.


```suggestion
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skypilot: 0.8.1 -> 0.12.0
Date: Sun, 19 Apr 2026 22:46:51 +0000
Message-ID: <511582.rc3107629752@nixpkgs.nixlore.dev>
In-Reply-To: <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
References: <511582@nixpkgs.nixlore.dev> <511582.patch.be48fe65306b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511582#discussion_r3107629752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
> @@ -1,50 +1,244 @@
> [...]
> +  #    pytest-xdist
> +  #  ];
> +
> +  pythonImportsCheck = [
> +    "sky"
>    ];
>  
> +  versionCheckProgramArg = "--version";

```suggestion
```
This is the default.

However, you don't have `versionCheckHook` in `nativeCheckInputs` (you don't have `nativeCheckInputs` at all AFAICT.

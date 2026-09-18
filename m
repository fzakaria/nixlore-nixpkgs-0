From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ketch: 0.14.0 -> 0.17.0
Date: Fri, 18 Sep 2026 03:18:16 +0000
Message-ID: <564213.rc4043509529@nixpkgs.nixlore.dev>
In-Reply-To: <564213.patch.4fb7caf3de70@nixpkgs.nixlore.dev>
References: <564213@nixpkgs.nixlore.dev> <564213.patch.4fb7caf3de70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564213#discussion_r4043509529
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
> @@ -28,6 +28,9 @@ buildGoModule (finalAttrs: {
>    ];
>  
>    doInstallCheck = true;
> +  checkFlags = [ "-skip=^TestRegistryConfigCompatibilityGolden$" ];
> +  # config user_agent field does not align due to setting version via ldflags

```suggestion
  # config user_agent field does not align due to setting version via ldflags
  checkFlags = [ "-skip=^TestRegistryConfigCompatibilityGolden$" ];
```

From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycbor: 0.6.1 -> 7.0
Date: Tue, 05 May 2026 11:46:41 +0000
Message-ID: <512983.rc3188144122@nixpkgs.nixlore.dev>
In-Reply-To: <512983.patch.0be98faa2c54@nixpkgs.nixlore.dev>
References: <512983@nixpkgs.nixlore.dev> <512983.patch.0be98faa2c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512983#discussion_r3188144122
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinycbor/package.nix b/pkgs/by-name/ti/tinycbor/package.nix
> @@ -1,27 +1,28 @@
> [...]
> +  version = "7.0";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "tinycbor";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-JgkZAvZ63jjTdFRnyk+AeIWcGsg36UtPPFbhFjky9e8=";
> +    sha256 = "sha256-Fuw/hV3tVzoKf2Xrw64xuU+7xzSRPWL/ZdLjF0qICDY=";

```suggestion
    hash = "sha256-Fuw/hV3tVzoKf2Xrw64xuU+7xzSRPWL/ZdLjF0qICDY=";
```

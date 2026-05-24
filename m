From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 147.0.3912.98 -> 148.0.3967.54
Date: Sun, 24 May 2026 05:26:50 +0000
Message-ID: <519533.rc3293945263@nixpkgs.nixlore.dev>
In-Reply-To: <519533.patch.45ae0cc8b220@nixpkgs.nixlore.dev>
References: <519533@nixpkgs.nixlore.dev> <519533.patch.45ae0cc8b220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519533#discussion_r3293945263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -11,33 +11,12 @@
> [...]
> -    in
> -    fetchzip {
> -      url = "https://msedgedriver.azureedge.net/${finalAttrs.version}/edgedriver_${suffix}.zip";
> -      inherit hash;
> -      stripRoot = false;
> -    };
> +  version = "148.0.3967.54";
> +  src = fetchzip {

```suggestion
  version = "148.0.3967.54";

  src = fetchzip {
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Mon, 10 Aug 2026 22:10:37 +0000
Message-ID: <542085.rc3753783339@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.06fd127f0293@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.06fd127f0293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3753783339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  passthru = {
> +    inherit ipuVersion ipuTarget;
> +  };
> +
> +  meta = with lib; {
> +    description = "HAL for processing of images in userspace";
> +    homepage = "https://github.com/intel/ipu7-camera-hal";
> +    license = licenses.asl20;

```suggestion
  meta = {
    description = "HAL for processing of images in userspace";
    homepage = "https://github.com/intel/ipu7-camera-hal";
    license = lib.licenses.asl20;
```

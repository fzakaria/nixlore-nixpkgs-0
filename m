From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 26 Jan 2026 11:40:53 +0000
Message-ID: <479132.c3799144292@nixpkgs.nixlore.dev>
In-Reply-To: <479132@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#issuecomment-3799144292
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash mismatch on `x86_64-linux`:

```
error: hash mismatch in fixed-output derivation '/nix/store/6gk14j9db991f00bhwlx8sslh33f0sas-opencode-desktop-1.1.30-vendor-staging.drv':
         specified: sha256-bDerZNh8zzd7JgvPI5PSjCVnFwOEV4eyy21mkK3cTms=
            got:    sha256-bLM/ZcUaaswFrg+WogY81HnTn5do/7tu+JA/+tJNmMw=
error: Cannot build '/nix/store/ig0j8jiydnwi0bxyfkn05zjw7kzc0728-opencode-desktop-1.1.30-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dbpc7sxmjksmzkal9wf43jsmdna8r4d2-opencode-desktop-1.1.30-vendor
error: Cannot build '/nix/store/dwah21n8bjzlkm5857wcsajhri22z1n5-opencode-desktop-1.1.30.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gj0axpk7dchapafrycki1pxaj9ycflgb-opencode-desktop-1.1.30
```

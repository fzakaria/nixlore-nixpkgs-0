From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: 17.3.3 -> 17.3.5
Date: Tue, 09 Dec 2025 14:47:49 +0000
Message-ID: <462197.c3632656319@nixpkgs.nixlore.dev>
In-Reply-To: <462197@nixpkgs.nixlore.dev>
References: <462197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462197#issuecomment-3632656319
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I get the old hash:
```console
error: hash mismatch in fixed-output derivation '/nix/store/d4g3ii97iji7b3l21lh8sh3y374ccjvi-navicat17-premium-en-x86_64.AppImage.drv':
        likely URL: https://web.archive.org/web/20251116110138/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage
         specified: sha256-gUFWWhmZDPhtoKovWyp/i/SrOX9AGYj1W92QiHAxhgI=
            got:    sha256-gXXj2FXOw2OHUTaX5XYtd0/nL/E/hNmcmvc0TDaOCUQ=
```

Seems like the new link redirects to the old link:
```console
❯ curl -I https://web.archive.org/web/20251116110138/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage | grep location  
location: https://web.archive.org/web/20251008050849/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage
```

From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vessel: deprecate phases
Date: Sat, 11 Oct 2025 00:12:16 +0000
Message-ID: <435079.c3392633686@nixpkgs.nixlore.dev>
In-Reply-To: <435079@nixpkgs.nixlore.dev>
References: <435079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435079#issuecomment-3392633686
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
vessel> 
vessel> ***
vessel> We cannot download the full version automatically, as you require a license.
vessel> Once you bought a license, you need to add your downloaded version to the nix store.
vessel> You can do this by using "nix-prefetch-url file://$PWD/vessel-12082012-bin" in the
vessel> directory where you saved it.
vessel> 
vessel> ***
vessel> 
copying path '/nix/store/bbpi1yrsb945ql7xiib0syxm0kad51qs-gupnp-igd-1.6.0' from 'https://cache.nixos.org/'...
error: Cannot build '/nix/store/xfggpw3zw4kywy93x0iiia7c1ff8mimm-vessel-12082012-bin.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qmkagkp6y6fkr8ynrfz3qgpf3184095z-vessel-12082012-bin
       Last 9 log lines:
       >
       > ***
       > We cannot download the full version automatically, as you require a license.
       > Once you bought a license, you need to add your downloaded version to the nix store.
       > You can do this by using "nix-prefetch-url file://$PWD/vessel-12082012-bin" in the
       > directory where you saved it.
       >
       > ***
       >
       For full logs, run:
         nix log /nix/store/xfggpw3zw4kywy93x0iiia7c1ff8mimm-vessel-12082012-bin.drv
```
Huh... This is the first time I've seen something like this...

From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wqy_zenhei: use installFonts
Date: Sun, 31 May 2026 18:48:18 +0000
Message-ID: <523776.c4587699784@nixpkgs.nixlore.dev>
In-Reply-To: <523776@nixpkgs.nixlore.dev>
References: <523776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523776#issuecomment-4587699784
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes! we don't want make to run
```
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run:
         nix log /nix/store/nb9jmcsw1c2950xsij0ch1603naqkjh2-wqy-zenhei-0.9.45.drv
```

(this is what you get if the installPhase is not there)

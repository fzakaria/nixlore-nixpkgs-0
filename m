From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/NIXOS_OZONE_WL: NIXOS_OZONE_WL is outdated for newer electron apps
Date: Fri, 14 Nov 2025 19:39:59 +0000
Message-ID: <461622.c3534295968@nixpkgs.nixlore.dev>
In-Reply-To: <461622@nixpkgs.nixlore.dev>
References: <461622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461622#issuecomment-3534295968
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However `NIXOS_OZONE_WL` in nixpkgs is achieved by adding the `--ozone-platform-hint=auto` in electron app desktop files (if I understand correctly

No, it's different in _every single app_. So you'd have to change apps en masse, or add a hook for this.

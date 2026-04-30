From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-freeze: rename from hyprfreeze; 1.2.0 -> 2.0.2
Date: Thu, 30 Apr 2026 03:12:51 +0000
Message-ID: <508697.c4349438603@nixpkgs.nixlore.dev>
In-Reply-To: <508697@nixpkgs.nixlore.dev>
References: <508697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508697#issuecomment-4349438603
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dammit, missed that in review. Fixed in #514931. Until then, you can replace `pkgs.wl-freeze` with: 
```nix
(pkgs.wl-freeze.overrideAttrs { nativeBuildInputs = [ pkgs.makeWrapper pkgs.installShellFiles]; })
```

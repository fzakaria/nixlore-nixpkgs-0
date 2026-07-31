From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/*: Fix some pkgs.systemd references
Date: Fri, 31 Jul 2026 12:06:47 +0000
Message-ID: <547726.c5142681249@nixpkgs.nixlore.dev>
In-Reply-To: <547726@nixpkgs.nixlore.dev>
References: <547726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547726#issuecomment-5142681249
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc (clevis) @JulienMalka, @camillemndn, (homebridge) @fmoda3, (duckdns) @notthebee, 

Would appreciate taking a look to see if your modules are broken by overriding `config.systemd.package` and/or `config.boot.initrd.systemd.package`. We're doing this temporarily in upstream NixOS to work around a libaudit bug. See #547195.

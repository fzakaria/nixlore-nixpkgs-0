From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Wed, 23 Sep 2026 13:06:46 +0000
Message-ID: <549241.c5795390478@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5795390478
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but `powerdevil` _is_ included `environment.systemPackages` if you run `plasma` and set `config.powerManagement.enable`...

doesn't `dbus` read everything under `/run/current-system/sw/share/dbus-1`? i thought it did...

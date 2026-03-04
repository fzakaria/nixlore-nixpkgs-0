From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Wed, 04 Mar 2026 22:20:16 +0000
Message-ID: <488429.c4000665079@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-4000665079
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I am all for not requiring bash in the initrd, but this very PR introduced a compatibility mechanism that keeps `powerUpCommands` working. There was no requirement on a technical level to simultaneously deprecate it. (And the asymmetry between `powerUpCommands` being deprecated and `powerDownCommands` not being deprecated is just odd.)

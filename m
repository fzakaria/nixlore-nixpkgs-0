From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome: Ordering Cycle
Date: Thu, 06 Nov 2025 23:44:01 +0000
Message-ID: <459304.c3499863406@nixpkgs.nixlore.dev>
In-Reply-To: <459304@nixpkgs.nixlore.dev>
References: <459304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459304#issuecomment-3499863406
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the loop might have been introduced here: https://github.com/NixOS/nixpkgs/pull/440720/files#diff-83b758b1d8273403f59c2f2a6ae411f7f59f3add324cc88976c0722db587ef48 (On `nixos/modules/services/desktops/gnome/gnome-initial-setup.nix`)

I don't think I will have time to tinker/check the ordering until sunday so if anyone can/wants to work on this I would appreciate it. :3

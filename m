From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 08 Jul 2026 15:54:24 +0000
Message-ID: <534821.c4916669230@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-4916669230
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [updated Bezel to v0.1.8](https://github.com/yzhou216/nixpkgs/blob/bezel-init/pkgs/by-name/be/bezel/package.nix#L13), added a proper [`postPatch` section](https://github.com/yzhou216/nixpkgs/blob/bezel-init/pkgs/by-name/be/bezel/package.nix#L28-31) that makes the dispatcher properly locate `sh`, and removed `bash` from the [systemd unit's default path](https://github.com/yzhou216/nixpkgs/blob/bezel-init/nixos/modules/services/hardware/bezel.nix#L57) since that's no longer necessary

Edit: after checking with nixpkgs-review also updated package and cargo hash

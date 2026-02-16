From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Mon, 16 Feb 2026 15:01:18 +0000
Message-ID: <489889.c3908953429@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-3908953429
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, the `nixpkgs.config` was added before `config` was made into a module, so I think no one came around to ever changing it to make use of this module. Maybe someone like @roberth who has more insight into the module system, would know.

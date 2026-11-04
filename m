From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noctalia-greeter: greeter finds no sessions (session dirs not passed via XDG_DATA_DIRS)
Date: Wed, 04 Nov 2026 21:06:33 +0000
Message-ID: <582861.c6642117189@nixpkgs.nixlore.dev>
In-Reply-To: <582861@nixpkgs.nixlore.dev>
References: <582861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582861#issuecomment-6642117189
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have certainly not had this problem. I'm using noctalia-greeter for my daily driver. To be fair I'm not against adding said line to the module, but also I'm very puzzled how you're running into this bug. Also, don't set `sessionPackages` manually, there's an umbriel module: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/wayland/umbriel.nix

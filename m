From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 06 Jul 2026 12:55:17 +0000
Message-ID: <536590.c4893023469@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4893023469
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I also set `programs.fuse.enable = true` and it works for me now too.

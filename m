From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/version.nix: Do not define IMAGE_VERSION
Date: Mon, 11 May 2026 14:27:45 +0000
Message-ID: <518546.c4421617905@nixpkgs.nixlore.dev>
In-Reply-To: <518546@nixpkgs.nixlore.dev>
References: <518546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518546#issuecomment-4421617905
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protocol for what exactly? Why was I tagged here? I don't work on gnome.

@NixOS/gnome would be the correct team to tag.
Also probably this should go to `staging-nixos` rather than `staging`, as the bot message says.

Re: the PR overall, we'd have to do that for the all the mentioned attrs then, it will get unwieldy quickly. So probably we want a better function for the same.

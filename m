From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Sat, 14 Nov 2026 11:25:16 +0000
Message-ID: <587731.c6876556992@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-6876556992
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze great find, thanks! The issue seems to be resolved when I apply that patch: https://github.com/craigfurman/nix-configs/commit/58d32d99be6ea4fed7d5ea847fec9431dcd656b4

How would you normally proceed with GNOME issues like this? Add the unmerged patch to nixpkgs, or ask users to override until the upstream fix is released? I suppose it might depend on how widespread this issue is.

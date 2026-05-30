From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: create uninitialized /etc/machine-id with readonly /etc/
Date: Sat, 30 May 2026 21:56:53 +0000
Message-ID: <523894.c4584969584@nixpkgs.nixlore.dev>
In-Reply-To: <523894@nixpkgs.nixlore.dev>
References: <523894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523894#issuecomment-4584969584
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reference to nix-community/preservation. I used the same approach with systemd-tmpfiles to initialize /var/lib/nixos/machine-id.

This is outside the scope of the PR, but perhaps it would be beneficial to bring something similar to the preservation library into core nixos?

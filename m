From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.5.3 -> 3.6.2
Date: Tue, 14 Jul 2026 16:14:24 +0000
Message-ID: <539059.c4971409762@nixpkgs.nixlore.dev>
In-Reply-To: <539059@nixpkgs.nixlore.dev>
References: <539059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539059#issuecomment-4971409762
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that "weird issue" is the result of the old hash matching a path already in your store, this is unfortunately a design choice made in the original nix PhD dissertation.

_if FODs didn't `name="source"` then this would not be an issue, but changing it woudl break other things grumble grumble_

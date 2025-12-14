From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hylafaxplus: doesn't expose faxsetup binary and tries to write to Nix store
Date: Sun, 14 Dec 2025 13:29:04 +0000
Message-ID: <470549.c3651028372@nixpkgs.nixlore.dev>
In-Reply-To: <470549@nixpkgs.nixlore.dev>
References: <470549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470549#issuecomment-3651028372
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use the NixOS hylafax module, i.e., the NixOS options under [`services.hylafax`](https://search.nixos.org/options?channel=unstable&query=hylafax) to configure you fax server?  That's the supported way of using hylafaxplus.

If -- for some reason -- you require to use `faxsetup`, you can try `faxsetup -with-DIR_SPOOL=...` to guide it to the intended spool directory.

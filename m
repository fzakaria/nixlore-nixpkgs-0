From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Sun, 15 Feb 2026 16:20:11 +0000
Message-ID: <428084.c3904757932@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3904757932
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For

> 4. Use modular service to implement traditional service and distill instructions

One module that could probably be easily converted to modular services is the Authelia module. I’m basing that off the fact that it is already equipped to handle multiple instances https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/security/authelia.nix#L278

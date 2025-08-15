From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 11:09:23 +0000
Message-ID: <433774.c3191268735@nixpkgs.nixlore.dev>
In-Reply-To: <433774@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#issuecomment-3191268735
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What formatter are you using? You should try the RFC version of `nixfmt`.

No, you should not be using `nixfmt` at all. You should be using `treefmt`, which always makes sure to run the right formatters with the right configuration.

You can run that:
- by entering `nix-shell` in the nixpkgs repo and then `treefmt` (recommended) or
- by running `nix fmt` (note the space!!)

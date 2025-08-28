From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Thu, 28 Aug 2025 09:19:35 +0000
Message-ID: <434361.c3232663495@nixpkgs.nixlore.dev>
In-Reply-To: <434361@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#issuecomment-3232663495
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what you tried running, I gave a look at the xkbvalidate cli but can't get to this output.

It's a `system.check` (a built-time test) that runs if you enable the X server, see nixos/modules/services/x11/xserver.nix.

> Have you tried with "neolight:neolight" option? It's called like this in this version (to better match the upstream package)

Yes, I tested with both the layout and the option applied on top of another layout.

From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Wed, 27 Aug 2025 08:23:43 +0000
Message-ID: <436434.c3227264262@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#issuecomment-3227264262
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the code review!
I just rewrote `genAttrs` with `genAttrs'`, and `nix-instantiate --eval --strict lib/tests/misc.nix` succeeds.

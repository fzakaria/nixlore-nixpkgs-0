From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Mon, 19 Jan 2026 22:36:40 +0000
Message-ID: <481526.c3770328647@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526#issuecomment-3770328647
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

who owns the socket? what are the permissions of the socket? what happens when someone specified socket location, owner, and permissions in the fpm configuration? acls? does this handle both path and ip based sockets? did you do any research into upstream php specifically suggesting not using this feature in production and the ramifications of doing so, then document them in the module? is there an easy escape hatch if someone doesn't want to/can't use this?

just a couple thoughts that come to mind.

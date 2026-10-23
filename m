From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.ajantv2: fix including in extraModulePackages
Date: Fri, 23 Oct 2026 08:42:18 +0000
Message-ID: <577714.c6361021007@nixpkgs.nixlore.dev>
In-Reply-To: <577714@nixpkgs.nixlore.dev>
References: <577714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577714#issuecomment-6361021007
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy c736bb8bdbadbff46b308d7c755a7b7bcda04900 broke including any modules that fail to sign their output (e.g. in this case because they've spun their own build system... don't ask) - was that intentional? Is this a decent workaround for this package?

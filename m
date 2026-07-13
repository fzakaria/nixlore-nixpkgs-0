From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 10.10.1 -> 11.0.4
Date: Mon, 13 Jul 2026 01:09:56 +0000
Message-ID: <541089.c4953569342@nixpkgs.nixlore.dev>
In-Reply-To: <541089@nixpkgs.nixlore.dev>
References: <541089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541089#issuecomment-4953569342
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a major dependency like this I dont think there are alternatives.
I think there was other versions of rocksdb packaged before as well for compatibility reasons.
I think adding a new _11 variant makes sense here.
You can tag the maintainers of the package that built to let them know this is available, then they can choose if they want to upgrade or not.

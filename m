From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.22.1 -> 2025.23.2
Date: Sun, 07 Dec 2025 18:03:42 +0000
Message-ID: <463896.c3622696484@nixpkgs.nixlore.dev>
In-Reply-To: <463896@nixpkgs.nixlore.dev>
References: <463896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463896#issuecomment-3622696484
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz it looks like @botnk only tries to build the package itself, and doesn't run the tests; is there a way to configure it so that it runs `shader-slang.passthru.tests` automatically in its usage of `nixpkgs-review`?

nixpkgs-review unfortunately refused this in https://github.com/Mic92/nixpkgs-review/issues/77 but maybe I can have the bot use nixpkgs-update instead...

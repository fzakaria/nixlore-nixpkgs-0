From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lego: {4.35.2 -> 5.2.2, enable __structuredAttrs and add versionCheckHook }
Date: Mon, 08 Jun 2026 13:07:57 +0000
Message-ID: <529467.c4649284652@nixpkgs.nixlore.dev>
In-Reply-To: <529467@nixpkgs.nixlore.dev>
References: <529467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529467#issuecomment-4649284652
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked a bit with acme and certificate renewal in the past, so thought i'd give it a shot. Got partway through the [migration guide](https://go-acme.github.io/lego/migration/cli/index.html), until I found out that the whole `renew` subcommand has been deprecated. Unfortunately this breaks all the tests, and the acme module will need to be updated :(. I don't feel comfortable significantly changing something of this scale, that i'm not extensively experienced with. I'm out of my depth and I see that there's a whole team for this, so I'll leave this here if it's useful to anyone as a starter. 

Feel free take over the branch, sorry for dead ping:)

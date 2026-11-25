From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 16:30:33 +0000
Message-ID: <593145.c7168093008@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7168093008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most likely candidate is 9cfa1089007329c9cd57fc0e6c2eb8b717c540c0. I'm a bit confused that the nixos test did not show anything. Digging into that now.

The test gets a HTTP/200 on the root of the vhost.

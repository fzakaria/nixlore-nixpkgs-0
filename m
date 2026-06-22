From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Mon, 22 Jun 2026 17:05:03 +0000
Message-ID: <512771.r4546392506@nixpkgs.nixlore.dev>
In-Reply-To: <512771@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#pullrequestreview-4546392506
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I could verify that it works (as in: allows me to access a running container via  `.shell_interact()` in the interactive driver, but the changes might suggest functionality that is _not there_ in regular non-interactive use. This should at least be pointed out with a big warning sign in the docs.

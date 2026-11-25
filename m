From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: backport musl build fix
Date: Wed, 25 Nov 2026 12:22:12 +0000
Message-ID: <592985.c7162280103@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985#issuecomment-7162280103
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the noise,I should have checked upstream `main` more carefully before adding a local patch!

I just noticed this was already fixed and merged upstream in https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e (for https://github.com/bus1/dbus-broker/issues/428), which isn't in a tagged release after v37 yet. I've updated the PR to backport that commit via `fetchpatch` instead.

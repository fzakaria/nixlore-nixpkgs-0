From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-test-runner: fix version, use hash
Date: Wed, 29 Jul 2026 11:10:10 +0000
Message-ID: <546912.c5116940475@nixpkgs.nixlore.dev>
In-Reply-To: <546912@nixpkgs.nixlore.dev>
References: <546912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546912#issuecomment-5116940475
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed for test suites in various components of the Lomiri DE, hence the >100 rebuilds. Upstream is definitely dead though, since this was a Canonical thing that they no longer use in their current-day software.

When the download eventually goes down with LaunchPad's Bazaar hosting (I assume nobody at Canonical is gonna bother with switching this over to Git), then I'll prolly switch it over to [Debian's import](https://salsa.debian.org/debian/dbus-test-runner/).

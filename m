From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/resolved:_dnsDelegates_fails_with_=E2=80=9Cattribute_?= =?utf-8?q?'Resolve'_missing=E2=80=9D?=
Date: Fri, 24 Jul 2026 13:33:45 +0000
Message-ID: <545142.c5070430911@nixpkgs.nixlore.dev>
In-Reply-To: <545142@nixpkgs.nixlore.dev>
References: <545142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545142#issuecomment-5070430911
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have anything set below `services.resolved.settings`, move it below `services.resolved.settings.Resolve` instead.

This is because systemd-resolved only has this single config section.

I don't see how the `dnsDelegates` option would play into this.

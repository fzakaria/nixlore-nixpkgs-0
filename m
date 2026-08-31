From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] proton-cli: 2.2.3 -> 3.4.0
Date: Mon, 31 Aug 2026 20:38:07 +0000
Message-ID: <553470.c5484250343@nixpkgs.nixlore.dev>
In-Reply-To: <553470@nixpkgs.nixlore.dev>
References: <553470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553470#issuecomment-5484250343
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed: retargeted at 2.10.0, which came out today.

@Patryk27 sorry, this needs another look - the `glib-networking` commit is gone.
2.10.0 solves the CAPTCHA in your own browser, so there's no webview left to
give a TLS backend to, and WebKitGTK, GTK and the wrapper leave with it
(closure 843.8 MiB -> 56.7 MiB). The rename and completions you reviewed are
unchanged. The release note moved to Backward Incompatibilities, since the
bigger jump removes and renames a few subcommands.

`nixpkgs-review` on master @ 06b225d77800: `proton-cli` and `nixpkgs-manual`
built, nothing failed.

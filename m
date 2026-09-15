From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Tue, 15 Sep 2026 10:53:31 +0000
Message-ID: <559244.c5679000922@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5679000922
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing [the state gnupg](https://media.ccc.de/v/2026-728-the-gpg-fail-aftermath-on-responsible-disclosure-gpg-and-the-state-of-security-in-2026) and its derivatives (including libgcrypt) is in, i very much approve reducing reliance on libgcrypt. Our maintenance of `libmicrohttpd` isn't great (see e.g. https://github.com/NixOS/nixpkgs/pull/554471, skipping a bunch of versions with security updates, PR sat untouched for a month), that doesn't invoke confidence either. I really wish we had meson subprojects for systemd...

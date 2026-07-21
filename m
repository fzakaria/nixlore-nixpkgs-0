From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] account-utils: 1.3.0 -> 1.4.0
Date: Tue, 21 Jul 2026 12:56:47 +0000
Message-ID: <543018.c5034308974@nixpkgs.nixlore.dev>
In-Reply-To: <543018@nixpkgs.nixlore.dev>
References: <543018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543018#issuecomment-5034308974
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doc building complains about missing author information, opened https://github.com/thkukuk/account-utils/issues/27 upstream.
Other than this, builds on both `aarch64-linux` and `x86_64-linux`, with the relevant tests succeeding.

We may want to wire up `/etc/pwaccessd.conf` in the NixOS module, but we can do that after the package update. The defaults are sensible for now.

Upstream changes look sensible. More documentation and CI tests, and some changes to bring password ages in line with pam behavior.

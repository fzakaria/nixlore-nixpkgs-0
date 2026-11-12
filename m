From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg_owt: 0-unstable-2026-10-30 -> 0-unstable-2026-11-11
Date: Thu, 12 Nov 2026 01:34:28 +0000
Message-ID: <578055.c6811761067@nixpkgs.nixlore.dev>
In-Reply-To: <578055@nixpkgs.nixlore.dev>
References: <578055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578055#issuecomment-6811761067
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to analysis by GPT-6.1-Sol, these embedded TLS certificates aren't actually used.

Exactly. Since the [latest build no longer](https://github.com/desktop-app/tg_owt/commit/2ae9991a7f2278395f9716a2152e61b3cfed7a7a) bundles the roots, I think bumping the version is fine too, as I mentioned [here](https://github.com/desktop-app/tg_owt/pull/182#issuecomment-6723027675).

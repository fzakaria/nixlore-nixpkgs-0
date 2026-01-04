From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Sun, 04 Jan 2026 17:41:33 +0000
Message-ID: <475715.c3708282132@nixpkgs.nixlore.dev>
In-Reply-To: <475715@nixpkgs.nixlore.dev>
References: <475715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475715#issuecomment-3708282132
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius , please review this PR. Thank you!

Regarding the workflow failure: this is because systemd depends on cryptsetup, while the code here only use `systemd`'s `libcryptsetup-token-systemd-*.so`.
I tried to solve this problem, but gave up.

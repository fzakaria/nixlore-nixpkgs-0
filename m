From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Sun, 05 Oct 2025 22:14:14 +0000
Message-ID: <448952.c3369374542@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#issuecomment-3369374542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this will remain eternally broken, so why keep it?

I have prior art for such an issue with music-assistant, where airplay support depends on openssl 1.1. There are just some things that we cannot package, because they'd be unreasonable.

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlisp: change upstream to Debian
Date: Tue, 28 Apr 2026 06:42:52 +0000
Message-ID: <514276.c4332953772@nixpkgs.nixlore.dev>
In-Reply-To: <514276@nixpkgs.nixlore.dev>
References: <514276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514276#issuecomment-4332953772
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original upstream www.newlisp.org [does not resolve](https://radar.cloudflare.com/scan/61ab7bae-c727-4d50-96a0-702b35552f73/summary). So I have to change it to the [source archive by Debian](https://packages.debian.org/trixie/source/newlisp).

Is there a precedent of using debian package mirrors as an upstream source in nixpkgs?

Wikipedia does list a github mirror for newlisp, but with a dead homepage, dead forum and >6 years without any upstream release it might be good to drop unless in active use?

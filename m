From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/containers: localAddress blocks gateway configuration (no internet in container)
Date: Sun, 12 Apr 2026 12:34:12 +0000
Message-ID: <509247.c4231513251@nixpkgs.nixlore.dev>
In-Reply-To: <509247@nixpkgs.nixlore.dev>
References: <509247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509247#issuecomment-4231513251
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm observing a similar issue (very recent) in VM tests, raised as https://github.com/NixOS/nixpkgs/issues/509254.

Possibly triggered/caused by https://github.com/NixOS/nixpkgs/commit/355908755a54d1f0c7311284185fcc5b60fb5f68 from https://github.com/NixOS/nixpkgs/pull/481473

From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-meet{,-frontend}: 0.14.0 -> 0.15.0; lasuite-meet: refactor; nixos/lasuite-meet: refactor; nixos/lasuite-meet: add addons settings
Date: Wed, 06 May 2026 20:58:58 +0000
Message-ID: <517396.rc3197458520@nixpkgs.nixlore.dev>
In-Reply-To: <517396.rc3197106029@nixpkgs.nixlore.dev>
References: <517396@nixpkgs.nixlore.dev> <517396.rc3197106029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517396#discussion_r3197458520
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-meet/package-lock.json b/pkgs/by-name/la/lasuite-meet/package-lock.json

Some entries don't have a `resolved` nor a `integrity` fields so npm fails.
Maybe I should put a comment for this.

PS: this is the case for at least the `selderee` package.

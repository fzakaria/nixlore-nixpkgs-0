From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Tue, 09 Sep 2025 12:27:03 +0000
Message-ID: <441113.c3270487110@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3270487110
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, upstream is fixing it somehow: facebook/pyrefly#1057

Good to hear.

If you don't want to wait for the next bump you could either disable the test or backport the patch, until then.

If that patch applies cleanly, you could fetch it using `fetchpatch2`, as per: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

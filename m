From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: migrate package with custom argument to by-name
Date: Mon, 02 Nov 2026 13:15:28 +0000
Message-ID: <581949.c6578074948@nixpkgs.nixlore.dev>
In-Reply-To: <581949@nixpkgs.nixlore.dev>
References: <581949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581949#issuecomment-6578074948
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR description is plain wrong (but not part of the commit message), because instead of using `util-linux` we already passed in `util-linuxMinimal` at the callsite.

So this zero rebuilds.

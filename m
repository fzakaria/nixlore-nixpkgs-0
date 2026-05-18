From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 9.1.3 -> 10.0.1
Date: Mon, 18 May 2026 23:26:25 +0000
Message-ID: <521640.rc3262758329@nixpkgs.nixlore.dev>
In-Reply-To: <521640.rc3262187914@nixpkgs.nixlore.dev>
References: <521640@nixpkgs.nixlore.dev> <521640.rc3262187914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521640#discussion_r3262758329
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix

Looking at the changelog, they swapped back to pypresence in their builds in v8.2.3, probably when it started updating again.
So, either no-one uses it in nixpkgs or lynxpresence still works fine for now.

Up to you whether you would prefer to wait.
If we want this to come after, we should def re-make that PR, since it seems to have been drafted ~a year ago and then left alone.

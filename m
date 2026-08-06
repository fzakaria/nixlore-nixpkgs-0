From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] gdk-pixbuf: 2.44.6 -> 2.44.7
Date: Thu, 06 Aug 2026 18:33:48 +0000
Message-ID: <549703.r4877418446@nixpkgs.nixlore.dev>
In-Reply-To: <549703@nixpkgs.nixlore.dev>
References: <549703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549703#pullrequestreview-4877418446
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing onto the merge base between `release-26.05` and `staging-26.05` (2f2ba5910d85935ab513cd25545dbf44179ac4a3 at the time of writing):
  - Verified that `gdk-pixbuf` and `gdk-pixbuf.passthru.tests` build on `x86_64-linux`
  - Verified basic functionality of the `gdk-pixbuf-thumbnailer` binary on `x86_64-linux`

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>

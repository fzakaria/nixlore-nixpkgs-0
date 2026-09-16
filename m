From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] gdk-pixbuf: 2.44.7 -> 2.44.8
Date: Wed, 16 Sep 2026 21:46:38 +0000
Message-ID: <563875.r5228684774@nixpkgs.nixlore.dev>
In-Reply-To: <563875@nixpkgs.nixlore.dev>
References: <563875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563875#pullrequestreview-5228684774
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.05` and `staging-26.05` (ea9dd423745ee1c6babe19d64cd5d97da1003fe4 at the time of writing) on `x86_64-linux`:
  - Verified that all of `gdk-pixbuf{,.passthru.tests}` build
  - Verified basic functionality of the `gdk-pixbuf-thumbnailer` binary

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>

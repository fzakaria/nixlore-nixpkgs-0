From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Thu, 15 Oct 2026 21:54:15 +0000
Message-ID: <574030.r5540404780@nixpkgs.nixlore.dev>
In-Reply-To: <574030@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030#pullrequestreview-5540404780
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not a big fan of the `buildUi` approach here.
Have you considered the somewhat standard approach of having an embedded frontend derivation that is copied in some step in the main derivation, e.g. like in pocket-id here: https://github.com/NixOS/nixpkgs/blob/f18760e025e8908c17af6969fe561cf827da8347/pkgs/by-name/po/pocket-id/package.nix

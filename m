From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: unresponsive on x86_64-linux
Date: Wed, 12 Aug 2026 14:52:27 +0000
Message-ID: <548480.c5268465957@nixpkgs.nixlore.dev>
In-Reply-To: <548480@nixpkgs.nixlore.dev>
References: <548480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548480#issuecomment-5268465957
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by https://github.com/NixOS/nixpkgs/pull/546636 (which should land on unstable soon) - if not, please re-open/comment.

The original issue for this PR was different, but I can not replicate this issue on master, so I think the JCEF fixes have fixed this as well. If not, it would be great if anybody that *can* replicate this issue opens a PR to fix it.

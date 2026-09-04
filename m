From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Fri, 04 Sep 2026 13:13:01 +0000
Message-ID: <559848.c5540939416@nixpkgs.nixlore.dev>
In-Reply-To: <559848@nixpkgs.nixlore.dev>
References: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848#issuecomment-5540939416
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. `pkgs/development/python-modules/pysam/default.nix` sets `HOME=$TMPDIR` in `preCheck` (random example, I knew the pattern I wanted and grepped to show an example in context).

Could you please try doing the same (and, if it works, make a PR)? I don't use any macOS devices (and don't want to), but I am fine with merging this fix for all platforms if it fixes any platform.

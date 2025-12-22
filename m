From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 23:56:20 +0000
Message-ID: <470774.c3684577568@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3684577568
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good! Turns one of the URLs was just wrong and there wasn't a problem with `fetchurl`. I just had it cached locally (and didn't use --check correctly). Everything is building now. The `nixpkgs-review-gha` build I triggered is still running, but already in the middle of the actual IDE builds. Fingers crossed that it finishes...

**I replaced brokenPlugins.json with an empty JSON array.**

I don't think that file is really all that important, and it's 2.8MB in size and can not be reliably fetched via archive.org anymore (see also https://github.com/NixOS/nixpkgs/pull/473384#issuecomment-3684416707 and related comments + my comments above)

As far as I can tell this can be reviewed again.

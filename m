From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Mon, 19 Oct 2026 23:55:30 +0000
Message-ID: <574002.r5578592528@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#pullrequestreview-5578592528
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With access to artifacts for both platforms, I haven't found anything drastic that is not already addressed here.

What was still spotted:

- LSP is (still?) broken.
- There's an issue with `codesign` package.

Both issues could probably be addressed separately.

(There was also `dockutil` breakage but I believe you had a plan to address it, as per Matrix.)

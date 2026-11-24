From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tuxedo-drivers: 4.25.0 -> 4.25.2_rc
Date: Tue, 24 Nov 2026 16:50:27 +0000
Message-ID: <587039.r6043596933@nixpkgs.nixlore.dev>
In-Reply-To: <587039@nixpkgs.nixlore.dev>
References: <587039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587039#pullrequestreview-6043596933
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`4.25.2_rc` is a release candidate. It looks like upstream tags each version with `_rc` first and adds the stable tag later.

The latest stable release is still 4.25.0. I would keep the package on 4.25.0 until 4.25.1 or 4.25.2 has a stable tag. ~~It might make sense to add `ignoredVersions = "_rc$";` to the `gitUpdater` so the bot does not keep proposing release candidates.~~ __Edit__: I had not seen it before, but #590055 already does that.

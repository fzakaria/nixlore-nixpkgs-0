From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:09:57 +0000
Message-ID: <595652.r6202897331@nixpkgs.nixlore.dev>
In-Reply-To: <595652@nixpkgs.nixlore.dev>
References: <595652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595652#pullrequestreview-6202897331
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream has neglected to update `AC_INIT([SoundTouch],[2.4.0],[http://www.surina.net/soundtouch])` when they did update their CMake-based version to `2.4.1`. I tried switching to `cmake` as the build system to see what would happen but then we get a broken `.pc` file so that's not a trivial change. But then substituting the correct version into `AC_INIT` would be nice.

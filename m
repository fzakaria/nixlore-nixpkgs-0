From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly (and thus watchman) on darwin
Date: Sun, 24 May 2026 01:39:07 +0000
Message-ID: <523460.c4527056976@nixpkgs.nixlore.dev>
In-Reply-To: <523460@nixpkgs.nixlore.dev>
References: <523460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523460#issuecomment-4527056976
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably the upstream https://github.com/facebook/folly/commit/fdde9bc360d525a1b2889b9ba89d671c3a13e72e commit fixes this, so we just need to bump the version. The Watchman update script handles bumping the whole stack, but there’s inevitably regressions and new things that need patching every time it’s done, so I can’t guarantee I’ll get around to it immediately.

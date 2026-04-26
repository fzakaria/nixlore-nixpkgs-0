From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 24.10.115 -> 26.02.116
Date: Sun, 26 Apr 2026 00:39:47 +0000
Message-ID: <512574.c4320915194@nixpkgs.nixlore.dev>
In-Reply-To: <512574@nixpkgs.nixlore.dev>
References: <512574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512574#issuecomment-4320915194
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tracking issue says that we should first try to bump version; then backport a patch from upsream; only then fall back to forcing CFLAGS / autoconf version.

There's https://github.com/roswell/roswell/commit/bae37247f1aa2e87298f1f6fa872086cf3d58763 that we could backport here.

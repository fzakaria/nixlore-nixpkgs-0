From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: skip tests failing on Darwin
Date: Sun, 24 May 2026 18:32:24 +0000
Message-ID: <520558.c4529621585@nixpkgs.nixlore.dev>
In-Reply-To: <520558@nixpkgs.nixlore.dev>
References: <520558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520558#issuecomment-4529621585
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, but that PR wasn’t merged until just now?

That’s the 26.0 to 26.4 update PR. 26.4 bumped the system libc++ to LLVM 21. It’s possible some versions of Node.js have issues with newer libc++ versions, but I’d expect them to manifest as build failures rather than as test failures.

From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: sign app bundle with stable identifier for TCC persistence
Date: Thu, 06 Aug 2026 13:26:15 +0000
Message-ID: <545653.c5205222270@nixpkgs.nixlore.dev>
In-Reply-To: <545653@nixpkgs.nixlore.dev>
References: <545653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545653#issuecomment-5205222270
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So perhaps the `Info.plist`/resource sealing does fix the issue with relocation, but I think you might be overstating what this PR solves. If you can confirm that permissions persist across rebuilds _when the source code changes_, let me know. I might be missing something.

My testing could be incorrect. I tested a rebuild, but binary might have been the same. Worst case scenario, it appears this PR would not change anything to the current state of things. It seems that `rcodesign` does a more thorough job with metadata (not sure that matters much in itself).

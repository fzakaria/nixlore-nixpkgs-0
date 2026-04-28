From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Tue, 28 Apr 2026 19:18:27 +0000
Message-ID: <512623.c4338354724@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4338354724
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djacu thanks for taking interest in the issue!

I quite like the idea of this fix!

A few things I'd suggest improving:
- Revert the unrelated 4→8 space re-indentation across `postPatch`. Right now the diff is artificially bloated and harder to review than it should be.
- Mention in the PR description that you need help with the `aarch64-linux` hash.
- Move the injection from inline `substituteInPlace` to a tracked `.patch` file for readability.

I hope to have a bit more time for a thorough review later this week.

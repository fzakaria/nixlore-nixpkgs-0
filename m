From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jiter: use the upstream Cargo.lock
Date: Sun, 06 Dec 2026 02:43:19 +0000
Message-ID: <598169.r6207854279@nixpkgs.nixlore.dev>
In-Reply-To: <598169@nixpkgs.nixlore.dev>
References: <598169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598169#pullrequestreview-6207854279
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a good idea, and there are a few items I need you to clear up.

1. Put each package in its own PR. (You may have done this already.)
2. Identify why each of these packages had a vendored `Cargo.lock`.  Use `git blame` to find the original PR where the file was vendored; there should be an explanation there.
3. If you are using a LLM to make the changes, you need to label the changes appropriately. "Trivial changes" is something like bumping a version number or adding a test to ignore (the kind of changes you're making are non-trivial).

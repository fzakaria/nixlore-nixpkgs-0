From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Fri, 20 Nov 2026 16:22:18 +0000
Message-ID: <584346.r5995551597@nixpkgs.nixlore.dev>
In-Reply-To: <584346@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#pullrequestreview-5995551597
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you! In general I think this is a great improvement!

I confirmed the outputs are "correct" (I didn't check the actual contents of the dicts, but all are at the right location). Only the hashes of da-dk and lt-lt changed, which are upstream changes.

Blockers:

- Please check `Follows the automation/AI policy.`, this check is not optional.
- The PR needs to be rebased.
- For a lot of languages the new logic doesn't find the README anymore, af-za, as-in, de-*, etc.). 
- Error handling (see my review comment)

An extra doc output for the docs would be nice, but that doesn't necessarily have to happen in this PR. We should also consider normalizing the readme names in the output (README.txt).

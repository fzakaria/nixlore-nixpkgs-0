From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim_lk: fix darwin segfault
Date: Mon, 09 Nov 2026 14:55:51 +0000
Message-ID: <585008.c6743156101@nixpkgs.nixlore.dev>
In-Reply-To: <585008@nixpkgs.nixlore.dev>
References: <585008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585008#issuecomment-6743156101
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't quite fit the AI policy with the ai patches.

I assume this is missing the appropriate disclosures.
Can you describe what was causing the segfault on darwin and how this addresses it? 

Several of the changes in this patch appear unrelated to any bug and are merely stylistic choices like the several removals of `doAssert`.

---

> The main problem bringing it up to upstream is that the repository is archived. So I've been in contact with the nitter creator.

Did you mean this comment to be on a different PR? This PR is patching `nim_lk`.

FWIW, I agree with @evanwporter that this should have been coordinated with upstream and submitted there.

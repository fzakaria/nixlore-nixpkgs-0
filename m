From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:54:03 +0000
Message-ID: <589077.r5924544258@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#pullrequestreview-5924544258
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for doing this!

I think this is well-written and I appreciate that this tries to give guidelines for the vast majority of cases without attempting to be a perfect law, but leaves room for case-specific decisions when appropriate.

The __sole__ reason that I'm "requesting changes" is that I'm uncomfortable with the wording of "never break master" as maintainer of glibc where a few things naturally fall through the cracks and are usually best addressed within ZHF or earlier. I do want to make sure that this is being discussed before a merge. If there's a major consensus on keeping it, I'm OK with discarding this, however we'll need to have a conversation about how we do large updates like this as a follow-up.

The other comments are for my own understanding and proposals for improvements. If the point about "merge to master" is addressed and the rest is still open, I'm explicitly OK with a discard if you feel that's appropriate.

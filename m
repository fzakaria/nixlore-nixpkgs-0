From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 26.10.0 -> 26.11.0
Date: Wed, 11 Nov 2026 13:53:40 +0000
Message-ID: <584170.c6797690339@nixpkgs.nixlore.dev>
In-Reply-To: <584170@nixpkgs.nixlore.dev>
References: <584170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584170#issuecomment-6797690339
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat in the PR for 26.10.0 (#573330) you mentioned that it would be okay to target master as well, does that apply to this PR as well? I'm assuming it was due to the security impact vs. the relatively low number of rebuilds for a staging PR, but I figured I'd ask because maybe spare build capacity factored in back then as well.

Also, what should we do about stable? I assume we should target staging-next-26.05 for the backport?

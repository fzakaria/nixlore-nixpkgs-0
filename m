From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Sun, 09 Nov 2025 07:50:06 +0000
Message-ID: <459543.c3507634561@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3507634561
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a general comment on the state of things right now, not a comment on this PR specifically:
I'm seeing many open PRs attempting to add more fields to meta and I'd like to advice some general caution and forethought here.
Adding & checking more fields is not free. It has real impact on evaluation, and the impact isn't apparent until a feature is in actual widespread use.

We need to make sure that we aren't just tacking on whatever is "useful" to anyone & that the implementations are as good as they can be.
These code paths, by their very nature, requires a way more nitpicky & thorough review process than most other parts of nixpkgs do.

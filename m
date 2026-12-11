From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Fri, 11 Dec 2026 02:02:41 +0000
Message-ID: <599954.rc4882089509@nixpkgs.nixlore.dev>
In-Reply-To: <599954.rc4872949241@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev> <599954.rc4872949241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#discussion_r4882089509
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md

> I can simply ask the author a follow up question and have them validate my interpretation, instead of validating the machine interpretation of their text.

Roundtrips are expensive. If the author wants to provide a version that is already verified by them and is on average easier to interpret than manually written one and is of the same length as what they wrote manually (both translations and corrections satisfy this) — yes, it is more efficient to just have the best version author can verify from the get-go.

> both the feedback component and the interpretation uncertainty are inherent in communication

Having an inherent problem is not a reason to make it worse actively. 

> From this perspective, I'd maybe even double down that I want fewer encoders between me and the sender's original "thought", and the shorter feedback loop.

If you cannot even appreciate the ways in which _the original_ thought is non-transmittable between subjects, well, a pity. I want the minimal lossiness between what I consume and what author takes responsibility for, and author-vetted rewrites by non-author on average improve the situation. Only _automated_ rewrites have the throughput for this to work, though.

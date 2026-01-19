From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Mon, 19 Jan 2026 15:49:52 +0000
Message-ID: <479442.c3769008243@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3769008243
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mate. The systemd maintainers were already pinged by CI, and you did a great job pissing ElvishJerrico of, who does a *lot* of the maintainance work. Pinging on matrix won't fix that. I can understand the dislike for the bash implementation, but frankly saying "So sorry, but [...]" when presented with an alternative approach is a wildly demeaning attitude you have towards existing systemd maintainers.

> Anyway, I think I'm going to withdraw from this PR and leave it to others.

This is honestly the sanest choice, and i think i will do the same. These systemd internals are intricate, and need proper thorough review. If all alternative approaches are met with such demeaning attitude, there is really not much motivation left to touch this PR at all. Nixpkgs is a volunteer-run project after all.

> So I’m tempted to just merge the go impl for now.

Yeah, no, i don't think that will happen in this current form. The PR doesn't even pass the very basic CI checks...

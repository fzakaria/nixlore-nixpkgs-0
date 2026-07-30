From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] tailscale: 1.98.8 -> 1.98.9
Date: Thu, 30 Jul 2026 07:02:14 +0000
Message-ID: <545463.c5127689910@nixpkgs.nixlore.dev>
In-Reply-To: <545463@nixpkgs.nixlore.dev>
References: <545463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545463#issuecomment-5127689910
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrox0 Could you explain a bit what happened here?

It *looks* like you might have self-merged your own PR in less then a day and without neither building it locally nor waiting for ofborg, who should have caught this - unless i am mistaken. Could you comment on whether my impression is correct, and if so how we could avoid such a situation in the future? 

I thought we would have enough guardrails in place by now that such trivially failing package builds wouldn't hit stable :( 

(EDIT: I fully understand that security-updates are often time-sensitive, and I appreciate the effort to keep tailscale up to date for stable users as well! My primary motivation is to find out how we could improve here as a project, either through technical checks and/or social policy)

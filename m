From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Tue, 28 Oct 2025 08:46:57 +0000
Message-ID: <456060.r3387411495@nixpkgs.nixlore.dev>
In-Reply-To: <456060@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#pullrequestreview-3387411495
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the ping! The assertion change does indeed look like black magic, but if it works i won't complain. The `tryEval` we had before was presumably slow and not much less hacky. Apparmor test still evals. I don't see any obvious issues with that part.

Edit: To clarify, i only looked at the apparmor changes, not the rest of the PR.

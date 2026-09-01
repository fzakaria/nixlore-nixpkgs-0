From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault-agent: make the start limit overridable
Date: Tue, 01 Sep 2026 16:10:06 +0000
Message-ID: <557337.c5496865211@nixpkgs.nixlore.dev>
In-Reply-To: <557337@nixpkgs.nixlore.dev>
References: <557337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557337#issuecomment-5496865211
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange not so much a problem.
i guess UX-wise the given priority here might be a matter of how opinionated a given value is.
in this case, i got the impression one might be more likely to prefer not to settle for these defaults.
`mkForce` achieves that, tho altered priorities here might one the one hand alleviate that UX, on the other hand help communicate that these values are a bit more subjective / specific to a use-case.
if you'd rather keep it as-is that's fine, if people do want this i can open again.

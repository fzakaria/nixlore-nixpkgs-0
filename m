From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: Split blocklist option into `caCertificateBlocklistFailOnNonMatching` and `caCertificateBlocklistIgnoreNonMatching`
Date: Sat, 21 Nov 2026 05:01:19 +0000
Message-ID: <581985.c7057627603@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985#issuecomment-7057627603
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "why bother blocking CAs yourself if nixpkgs does it already for you at all?"

@Ma27 I think the biggest reason for that is "anybody can do that way faster (mitigating immeidatly) than it takes NixOS to do a channel update".

And I think that's a good idea, so also think it's good that we-have-a-problem.com recommends a mitigation. It just doesn't recommend a good mitigation because NixOS so far didn't provide the right option it could use for it.

That's also why I don't find the situation too unlikely.

@lukegb Would you have a chance to check out https://github.com/nix-community/buildcatrust/pull/19 ? Then I could make this a non-draft-PR.

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 19:02:24 +0000
Message-ID: <531392.r4491886961@nixpkgs.nixlore.dev>
In-Reply-To: <531392@nixpkgs.nixlore.dev>
References: <531392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392#pullrequestreview-4491886961
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

that being said, I'm afraid cocoa-archive doesn't meet the qualifications to be included in Nixpkgs in our CONTRIBUTING.md. We usually only include packages that have existing user bases. Especially given that rust applications are quite expensive to build and serve (high CPU cost, high storage cost). 

I suggest that you look at the https://github.com/nix-community/NUR NUR as an alternative. Its a good place for packages like this!

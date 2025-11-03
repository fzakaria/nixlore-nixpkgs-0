From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: de-dupe maintainers list
Date: Mon, 03 Nov 2025 08:47:14 +0000
Message-ID: <456956.c3479466239@nixpkgs.nixlore.dev>
In-Reply-To: <456956@nixpkgs.nixlore.dev>
References: <456956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456956#issuecomment-3479466239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So either I'm holding these wrong or both runs have resulted in minimal *improvement* for CPU time, however relevant that is. I don't think this `unique` call here is any problem. We have a huge number of unmaintained packages and even the maintained packages very likely have very *few* maintainers. So the quadratic nature just doesn't play a role.

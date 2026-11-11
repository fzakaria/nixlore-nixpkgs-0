From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: increase rebuild limit for home-assistant updates
Date: Wed, 11 Nov 2026 22:11:38 +0000
Message-ID: <586932.c6808281003@nixpkgs.nixlore.dev>
In-Reply-To: <586932@nixpkgs.nixlore.dev>
References: <586932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586932#issuecomment-6808281003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kinda is. We're collecting too many individual commits at this point and fixing up the surrounding packages that get affected by our updates.

194 commits, 2253 rebuilds, so 11 rebuilds per package on average, skewed by home-assistant itself being around 1200 rebuilds with its testsuite split up.

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Mon, 07 Sep 2026 07:39:43 +0000
Message-ID: <539560.c5567018397@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-5567018397
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The immich 2.7.5 that's in 26.05 currently is now marked insecure ( #559289), so backporting v3 won't break things more than they currently are. It might be nicer to put it under a different attribute to require user opt-in, but that would complicate further backporting.

Well, insecure packages can still be installed. So the package is not non-functional, just known to have vulnerabilities. If you read and understand https://github.com/NixOS/nixpkgs/issues/544172 and accept the risk, you can just continue running 2.7.5 for now. 

There are also some instructions here on using the unstable channel just for Immich, while keeping the rest of the system on your current branch: https://github.com/NixOS/nixpkgs/issues/544172#issuecomment-5558405243

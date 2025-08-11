From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.9.4
Date: Mon, 11 Aug 2025 13:30:19 +0000
Message-ID: <429463.r3105914011@nixpkgs.nixlore.dev>
In-Reply-To: <429463@nixpkgs.nixlore.dev>
References: <429463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429463#pullrequestreview-3105914011
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> not sure if it's a good idea to replace all the instances of "filius" somewhere in the installPhase etc. with the pname variable…

That is indeed a bad idea, we even discourage the reusage of pname in most cases, but reverting is not something i would hold the merging for.

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>

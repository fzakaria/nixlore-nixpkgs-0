From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 19 Jun 2026 12:14:47 +0000
Message-ID: <523712.c4751435918@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4751435918
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding of the module system setting `problems.matchers = lib.mkForce [ ];` in https://github.com/NixOS/nixpkgs/blob/e96d4751b30be9c0420fa4cdafe77ae0445d059f/ci/eval/outpaths.nix#L30 should be all thats needed for this to work.

Will do some tests on this later today.

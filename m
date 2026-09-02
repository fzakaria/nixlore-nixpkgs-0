From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: add rocm support
Date: Wed, 02 Sep 2026 12:31:02 +0000
Message-ID: <558804.c5509556496@nixpkgs.nixlore.dev>
In-Reply-To: <558804@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804#issuecomment-5509556496
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indirectly related: do you need to enable rocm also in the underlying communication libraries, such as ucx and ucc?

That would certainly be helpful but it seems to work without that. You think we should define a local scope? Enabling rocmSupport in the nixpkgs config would do that anyway for all of them.

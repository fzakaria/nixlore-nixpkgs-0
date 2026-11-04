From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 04 Nov 2026 06:25:53 +0000
Message-ID: <569784.c6624219849@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6624219849
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need those newer dependencies or does upstream just do pinning which we can ignore?

I suspect this is just upstream pinning, but I haven't tested a build with relaxed dependencies. I've been running a build with an overridden Python scope for some time now though (resulting in duplicate Python packages, but oh well) and that's been working well.

I could give it a try but in general I'm no fan of relaxing deps because that is one more thing to maintain in this already large derivation. Also it takes over half an hour to run the tests so any experimentation requires patience.

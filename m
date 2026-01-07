From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 13:02:42 +0000
Message-ID: <477589.c3718769471@nixpkgs.nixlore.dev>
In-Reply-To: <477589@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#issuecomment-3718769471
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will this hurt reproducibility?
> 
> Why would it?

I recall that these kinds of optimizations can be non-deterministic and thus hurt reproducibility.

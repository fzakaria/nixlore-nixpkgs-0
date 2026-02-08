From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: retdec
Date: Sun, 08 Feb 2026 14:20:00 +0000
Message-ID: <466575.c3867294471@nixpkgs.nixlore.dev>
In-Reply-To: <466575@nixpkgs.nixlore.dev>
References: <466575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466575#issuecomment-3867294471
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think this was inevitable, the package was always really hacky and needed to deal with vendored dependencies.  I had a PR to improve it a little bit, but it never made it through review: https://github.com/NixOS/nixpkgs/pull/293962

And, given [the "limited maintenance mode" of the upstream repo](https://github.com/NixOS/nixpkgs/pull/293962), maybe it's easier to just remove the nixpkgs package.

I, for one, don't use the package anymore. If you need or want it, I'd be happy to try and help you get it working again. But otherwise, yeah idk.

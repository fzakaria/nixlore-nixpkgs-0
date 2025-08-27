From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 17:21:13 +0000
Message-ID: <436020.c3229078311@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3229078311
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from @emilazy's excellent [essay on the matter](https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3025472534):

> I want to strongly push back on the idea that maintainers of dependencies can reasonably be expected to be responsible for their downstream closures.

> especially if any of them happen to poke directly into internals in a way that the upstream maintainer may not even have been aware of.

I think the coordination here of being broken and being fixed is acceptable. Nixpkgs needs to be able to evolve. The mitigation you have available (pin the previous version until you make the appropriate fix in the overlay) is a great tradeoff that enables these sorts of changes.

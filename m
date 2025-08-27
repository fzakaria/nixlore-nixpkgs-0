From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Wed, 27 Aug 2025 21:04:18 +0000
Message-ID: <436020.c3229737340@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3229737340
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron 

> I think the coordination here of being broken and being fixed is acceptable. Nixpkgs needs to be able to evolve. The mitigation you have available (pin the previous version until you make the appropriate fix in the overlay) is a great tradeoff that enables these sorts of changes.

I think this is reasonable when downstream consumers are unknown. I don't think it's something we should encourage when the downstream consumer is a widely-used `nix-community` project. Nixpkgs can still evolve, but we should, at the very least, stage changes in dependent projects _which we own_ before making breaking changes.

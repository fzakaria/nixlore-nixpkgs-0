From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl5Packages.ModuleExtractUse: use checkInputs
Date: Mon, 23 Nov 2026 12:34:39 +0000
Message-ID: <579882.c7101305341@nixpkgs.nixlore.dev>
In-Reply-To: <579882@nixpkgs.nixlore.dev>
References: <579882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579882#issuecomment-7101305341
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @marcusramberg Any thoughts on this change? I can also strip the PR to only change the buildInputs -> checkInputs bit if that's less contentious. The reproducibility "fix" is nasty.

Yeah, let's do that for now. We're not in love with the whole find "fix" ;-)

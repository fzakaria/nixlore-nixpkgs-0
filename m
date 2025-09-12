From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Fri, 12 Sep 2025 21:22:09 +0000
Message-ID: <434096.c3286855476@nixpkgs.nixlore.dev>
In-Reply-To: <434096@nixpkgs.nixlore.dev>
References: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096#issuecomment-3286855476
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I created a PR fix here: https://github.com/NixOS/nixpkgs/pull/442479

Fyi, I found a couple possible fixes, I stuck to the one that's more limited in scope but am happy to do the more global one, but it would require careful review I imagine. Happy to answer any questions. This is my first PR in nixpkgs, I did my best to follow all the style + formatting guides, apologies if I missed something

@ConnorBaker @elliotberman

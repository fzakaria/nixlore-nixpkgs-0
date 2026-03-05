From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: 2.7.5 -> 2.8.1
Date: Thu, 05 Mar 2026 16:15:28 +0000
Message-ID: <495022.c4006206301@nixpkgs.nixlore.dev>
In-Reply-To: <495022@nixpkgs.nixlore.dev>
References: <495022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495022#issuecomment-4006206301
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SchahinRohani, I'm sorry for the early approval. I meant to convey the package is good. Which is, I have tested here.

Still, just now I realized that you have made a single commit. Please, make the commit adding yourself as a maintainer a discrete commit. (Like: "fluxcd: add SchahinRohani as maintainer")  Such that your entry as a maintainer and the package upgrade itself are untied. (And can be reversed, as required.) For example, let's say we need to rollback the upgrade, then we shouldn't rollback yourself as a maintainer. Also, if you ever want to leave being a maintainer you can reverse the commit, which is going to work. And the package remains untouched. Hope it makes sense.

Welcome as a fluxcd maintainer!

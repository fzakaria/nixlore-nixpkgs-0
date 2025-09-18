From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Thu, 18 Sep 2025 13:21:39 +0000
Message-ID: <443620.c3307427475@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#issuecomment-3307427475
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I think "unchanged" should come after the "updated".

Actually it's for running in the terminal that I have it the other way. The bottom of the screen being the most important metrics is pretty important, yet I do want to sanity check the others when I run it. Hence that being the order.

> Can we somehow hide some of these behind ``? Maybe just the unchanged variables entirely?

Yeah, I'll gladly hide the unchanged variables behind ``, but TBH in context on the [eval summary page](https://github.com/NixOS/nixpkgs/actions/runs/17811935287?pr=443620) there's already so much gunk that it doesn't really matter. I didn't find a good way to hide the footnotes, but because that's near the bottom of the page with the GitHub mostly useless stuff it seemed fine.

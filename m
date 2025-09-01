From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/deprecate freeform type bad type
Date: Mon, 01 Sep 2025 15:54:37 +0000
Message-ID: <439189.r3174111047@nixpkgs.nixlore.dev>
In-Reply-To: <439189@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189#pullrequestreview-3174111047
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i am in favor of this solution rather than #438558. The risk of changing merge further is currently to big, and feels a bit rushed, while this is the correct solution. Use `mergeDefinitions` fixing the merge behavior of freeform.

But also changing the freeform merge has the risk to reveal other regressions. That relied on freeform beeing unchecked.

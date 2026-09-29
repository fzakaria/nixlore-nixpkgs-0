From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 29 Sep 2026 03:56:19 +0000
Message-ID: <565635.c5883338493@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-5883338493
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have filed this issue upstream: https://github.com/golang/go/issues/81827. I will also work on a patch when I have the opportunity, but I'm not sure how long that process will take.

As stated above, I don't think this needs to be a hard blocker given it isn't a regression and this is an extremely niche usecase.

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl, jpegli: Fix file conflicts when installed together (proper split outputs)
Date: Sat, 20 Jun 2026 12:08:28 +0000
Message-ID: <533572.c4757703188@nixpkgs.nixlore.dev>
In-Reply-To: <533572@nixpkgs.nixlore.dev>
References: <533572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533572#issuecomment-4757703188
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really not sure if it's worthy to keep the benchmark thingy.

@leiserfg Well that's what I'm asking, is it as useful for `jpegli` as it is for `libjxl`?

For `libjxl`, people use this to figure out for their images what the best compression/performance/format tradeoffs are.

Now `jpegli` seems to be a JPEG encoding library for just normal JPEG but with the methods and code-base forked off `libjxl`. Does its benchmark tool actually give any info / help any decision making on whether or how to use `jpegli` (e.g. does it help people find the optimal settings, compression levels, etc, for their use case), or it is just an unmodified copy-over of the one from `libjxl`?

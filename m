From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 17:17:47 +0000
Message-ID: <479767.r3666724056@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#pullrequestreview-3666724056
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build now locally when skipping `animeko`, but I notice that `pycharm-oss` and `idea-oss` are using quite a significant amount of memory to build. I'm not sure this was the case before, I don't think so?

The `oss` packages also run (and show the correct cursor).

I personally don't think animeko should block this, if the issue is even caused by this PR, so LGTM!

I started a `nixpkgs-review-gha` run without animeko, to see if aarch64 builds.

Thanks for figuring this out!

pinging @pokon548 if you want to look into animeko.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Sun, 04 Jan 2026 13:59:53 +0000
Message-ID: <470517.c3708111084@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3708111084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found & fixed another reproducibility issue. The new URLs would add new versions into the cache when those are uploaded to NPM. Now it only includes the version that are actually needed by the build. If we want to be sure, we can also wait for a couple of days to make sure there are not more issues. I have 8 packages now with this fetcher version on 3 different platforms that are up-dated every 1-2 days with ~1000 unique users.

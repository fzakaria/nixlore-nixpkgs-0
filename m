From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: use Lua 5.5
Date: Sun, 11 Oct 2026 08:28:59 +0000
Message-ID: <572508.r5482547830@nixpkgs.nixlore.dev>
In-Reply-To: <572508@nixpkgs.nixlore.dev>
References: <572508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572508#pullrequestreview-5482547830
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also TBH I don't think it should be so urgent to merge this not yet released upstream commit, just because we are so eager to use the latest and greatest Lua. Lua 5.4 is recent enough, and this PR will cause us to manually update it to the next version. This is a downgraded experience since r-ryantm PRs are working great with this package, and upstream releases are frequent.

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-browser: init at 0.8.0
Date: Tue, 15 Sep 2026 15:33:32 +0000
Message-ID: <560940.r5212167397@nixpkgs.nixlore.dev>
In-Reply-To: <560940@nixpkgs.nixlore.dev>
References: <560940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560940#pullrequestreview-5212167397
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to the requirement of having at least one committer among its `meta.maintainers`, and its packaging deficiencies, as already pointed out above (thanks @iedame and @tree-sapii), there is also the additional issue of having a web browser based on `electron`.

@LordGrimmauld (among others) spent a lot of time getting rid of all the `electron`-based web browsers in nixpkgs. `electron` lacks basic security features a proper chromium has. Even `electron`'s own documentation calls this out. As tempting as it may be, please don't develop, package, or use web browsers that are based on electron.

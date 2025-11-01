From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pull-request-target: increase retries for prepare step
Date: Sat, 01 Nov 2025 19:45:48 +0000
Message-ID: <457603.c3476741215@nixpkgs.nixlore.dev>
In-Reply-To: <457603@nixpkgs.nixlore.dev>
References: <457603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457603#issuecomment-3476741215
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So a value of 10 retries here, would end up waiting for up to 6-7 minutes or so. That's quite high, but not out of every reasonable range.

The amount of time waiting would otherwise be up to the person clicking the retry button manually, which I can personally attest to being more than 6-7 minutes. Better the machine press it than a person. (And better yet, GitHub, get your compute humming to deliver that diff sooner!)

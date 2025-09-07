From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagefind: 1.3.0 -> 1.4.0
Date: Sun, 07 Sep 2025 11:08:42 +0000
Message-ID: <439845.c3263696997@nixpkgs.nixlore.dev>
In-Reply-To: <439845@nixpkgs.nixlore.dev>
References: <439845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439845#issuecomment-3263696997
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the NPM fetcher doesn't consider errno 56 a retryable error. Not going to make the debugging effort at this moment.

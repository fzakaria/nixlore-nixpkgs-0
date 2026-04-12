From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: enable treesitter tests
Date: Sun, 12 Apr 2026 21:13:12 +0000
Message-ID: <509368.c4232757883@nixpkgs.nixlore.dev>
In-Reply-To: <509368@nixpkgs.nixlore.dev>
References: <509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509368#issuecomment-4232757883
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The full functionaltest fails for various reasons. We dont have to run all of it but we can try enabling some of it, starting with the treesitter tests.

Sorry, missed that part. I didn't even realize we were skipping the tests for this long, I appreciate starting to enable them. Would be nice to enable more of the suite there does seem to be quite a bit of test coverage looking at how long this runs with the old `functionaltest`

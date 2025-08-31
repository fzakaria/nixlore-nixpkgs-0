From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php83Extensions.fileinfo
Date: Sun, 31 Aug 2025 12:39:35 +0000
Message-ID: <438882.c3240117662@nixpkgs.nixlore.dev>
In-Reply-To: <438882@nixpkgs.nixlore.dev>
References: <438882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438882#issuecomment-3240117662
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not related to the update, I can still build it just fine.

I don't know off the top of my head where phpt leaves more information. Perhaps it makes sense to run with `--keep-failed` and see if there's more information about the test failure in the build-dir?

That way we'd find out what exactly broke in the test, at least.

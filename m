From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka-unwrapped: 1.12.217 -> 1.12.218; migrate to by-name
Date: Tue, 05 May 2026 08:44:20 +0000
Message-ID: <515535.r4226490808@nixpkgs.nixlore.dev>
In-Reply-To: <515535@nixpkgs.nixlore.dev>
References: <515535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515535#pullrequestreview-4226490808
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I wanted to move it to by-name too.
Something we also have to do is to remove rlwrap, it isn't necessary anymore:
https://github.com/babashka/babashka/blob/9818f8e96ebd9437bf215fc7a727884eaef2f8aa/doc/news/2026-02-release-1.12.215.md#console-repl-improvements
(But probably it's better to do that on a following PR)

Reviewed-by: jlesquembre <jlesquembre@users.noreply.github.com>

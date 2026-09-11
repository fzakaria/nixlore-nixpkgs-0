From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Fri, 11 Sep 2026 01:16:49 +0000
Message-ID: <524225.c5627911735@nixpkgs.nixlore.dev>
In-Reply-To: <524225@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#issuecomment-5627911735
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but there might still be things that have been explicitly set which already are the defaults

dropped `dontConfigure`/`dontBuild` (no configure script or Makefile, so both phases were no-ops) and the `--hash-type sha256` flag in update.sh, which is prefetch-file's default. If you had something else in mind, point me at it.

> Also, it would be nice to have the same `finalAttrs` pattern as in the rest of nixpkgs to be able to use, notably, different versions

done

> And why not having included the darwin sources?

I just don't have a reliable way to test it. Possibly add it as a followup so people can test it separately?

From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add detachArg to toCommandLineGNU
Date: Tue, 15 Sep 2026 16:17:01 +0000
Message-ID: <495240.c5683834407@nixpkgs.nixlore.dev>
In-Reply-To: <495240@nixpkgs.nixlore.dev>
References: <495240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495240#issuecomment-5683834407
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry to put the real review after a nit)

Isn't this contrary to "gnu-style options"? I thought the whole point of this format is that it _doesn't_ use space separators. Wouldn't this usecase be better solved with a separate, non-gnu wrapper around `toCommandLine`? The usage in the `nix.gc` PR certainly looks like it'd benefit from that.

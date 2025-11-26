From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chawan: 0.2.2 -> 0.3.0
Date: Wed, 26 Nov 2025 18:14:06 +0000
Message-ID: <464253.c3582631758@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253#issuecomment-3582631758
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By removing the `MANCHA_MAN` setting that forced `mandoc` use, the `mancha -k` problems appear resolved.

That's good to hear, thanks a lot for getting this sorted out.

> I removed the wrapper for `cha`, only keeping `wrapProgram $out/bin/mancha ${makeWrapperArgs}`. Is this configuration correct for the intended purpose of the environment variables?

Yes, that sounds good.

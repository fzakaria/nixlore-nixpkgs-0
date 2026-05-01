From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 01 May 2026 17:21:53 +0000
Message-ID: <513476.c4360624373@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4360624373
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't build warp in the sandbox, it fails some tests.

Yeah I know, but IIRC, it fails more tests without this attribute.

> What can we do about this?

I can poke upstream I guess. In the meantime maybe we disable some tests?
Either way, this PR doesn't change `warp` whatsoever, so out of scope?

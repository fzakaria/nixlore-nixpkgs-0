From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Sun, 26 Jul 2026 10:48:19 +0000
Message-ID: <545234.c5083143970@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234#issuecomment-5083143970
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I believe forced thunk counts is nrThunks in the eval summary.

It seems like this is just counting created thunks: https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L974

I've some old hacky patches locally to get some more relevant numbers out of nix. Nothing pretty but perhaps a good starting point.

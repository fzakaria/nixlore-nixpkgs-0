From: "Triforcey" <Triforcey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Wed, 15 Jul 2026 02:24:10 +0000
Message-ID: <541998.c4976241838@nixpkgs.nixlore.dev>
In-Reply-To: <541998@nixpkgs.nixlore.dev>
References: <541998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541998#issuecomment-4976241838
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first contribution to nixpkgs. I'm not very familiar with the usual design paradigms used here. It's worth pointing out that instead of stripping the flag in the swift module, cc-wrapper could expose a function argument to deal with this. Some sort of cc version override, or a more explicit disableTLSArg type of flag.

My initial intuition was since the swift module is overriding the cc-wrapper it was the job of the override itself to address the flag mismatch.

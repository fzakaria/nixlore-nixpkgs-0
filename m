From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rocmPackages.rocprofiler-sdk: fix build with fmt 12.2.0
Date: Mon, 10 Aug 2026 14:43:38 +0000
Message-ID: <551149.c5241830545@nixpkgs.nixlore.dev>
In-Reply-To: <551149@nixpkgs.nixlore.dev>
References: <551149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551149#issuecomment-5241830545
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't think it's super worth it to deviate, it's mostly a simple fix for upstreams and packages in nixpkgs can always pin `fmt_11` if they want to; we seem to keep a lot of versions of this package around. i haven't seen a *ton* of failures for it either so i don't think the whack-a-mole is too bad.

it's only messy here because i wanted to take the patch since upstream had a fix, but pinning fmt_11 would work (though I'd be happy to do that if folks prefer)

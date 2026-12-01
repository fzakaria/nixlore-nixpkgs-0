From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bird2: 2.20.0 -> 2.20.1, bird3: 3.4.0 -> 3.4.1
Date: Tue, 01 Dec 2026 01:58:59 +0000
Message-ID: <595742.r6123835551@nixpkgs.nixlore.dev>
In-Reply-To: <595742@nixpkgs.nixlore.dev>
References: <595742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595742#pullrequestreview-6123835551
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changes look good, it builds on x86_64-linux and aarch64-linux, the test is also running on both plattorms (it should however be really extended at some point to cover more use cases), all seems okay to me.

I'm also happy to no longer be solely responsible for the package as maintainer :)

Regarding 26.05 i'm a bit unsure:

1) leave it as is
2) do an bump to 2.19.4 and 3.3.4
3) bump it to these versions

There really is plenty of choice with regards to supported bird versions these day ...

Reviewed-by: herbetom <herbetom@users.noreply.github.com>

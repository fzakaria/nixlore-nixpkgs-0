From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radar: init at 1.20.2
Date: Mon, 29 Jun 2026 20:36:10 +0000
Message-ID: <531629.c4836791504@nixpkgs.nixlore.dev>
In-Reply-To: <531629@nixpkgs.nixlore.dev>
References: <531629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531629#issuecomment-4836791504
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this error a few times already with macos:
> radar> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]

It might be expected, maybe you can look into it. If you can't find anything consider disabling tests for macos

Considering the fact, that it concerns only a few tests, you may be able to disable just these tests on macos, this might be the best way to do this

From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 20:40:46 +0000
Message-ID: <545925.c5085304691@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5085304691
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's have a look at both directly to see which one we prefer. Here's the other change: #546056

I verified it gives me a working `sage`, but the sage-tests are still running. I'll post the result here when I have it. 

The appeal of #546056 is that we get to use stock `ntl` builds. If this is the right fix it might also be possible to upstream the patch.

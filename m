From: "MrFaul" <MrFaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 27 Apr 2026 04:51:57 +0000
Message-ID: <502388.c4324216910@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4324216910
X-GitHub-Login: MrFaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can i use this with [SMLIGHT](https://smlight.tech/global/slzbmr5) network based thread radio?

You don't. And you don't have to. It has one inbuilt. 
Thread has very sensitive timings and using a remote radio is very very buggy despite the fact it should work.
But this is mostly an issue on the server that connects to the thread radio since apparently nobody bother to write an stable implementation for that feature.

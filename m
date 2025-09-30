From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Tue, 30 Sep 2025 22:53:22 +0000
Message-ID: <435082.c3354041850@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3354041850
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the point - we don't.

👍🏿 I'll reiterate one more time, that `pkgsCuda` is (1) not a counter-example (has in-tree consumers), and is (2) a compromise (purpose being to remove `torchWithCuda` &al)  https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2366142898 https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3312710850

> anything that makes interacting with allowUnfree (as opposed to allowUnfreePredicate) 

👍🏿 and, one more time, we have no tool that can "prove the closure is free", unless we simply never import nixpkgs with `allowUnfree` https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361011957 https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3312825980

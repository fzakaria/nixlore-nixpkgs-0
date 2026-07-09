From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Thu, 09 Jul 2026 16:49:55 +0000
Message-ID: <539623.c4927520531@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4927520531
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the build wasn't sandboxed when I didn't have kvm, and the tests must have succeeded?
Now that I've enabled virtualization again, those three tests fail for me as well (even though, as I understand, the virtualization isn't used).

I've added the three tests to the skip list and now the package builds for me again, also the `evcc.tests.evcc`.

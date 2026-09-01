From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixosTests.firewall-nftables: fix race condition
Date: Tue, 01 Sep 2026 12:56:31 +0000
Message-ID: <558149.c5494277434@nixpkgs.nixlore.dev>
In-Reply-To: <558149@nixpkgs.nixlore.dev>
References: <558149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558149#issuecomment-5494277434
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two independent issues in the test caused this:
>
> * Wrong check ordering: [...]
> * grep -q: [...]

While reading the git commit I did not understand why you changed the order. Can you also put that info in the commit message please?

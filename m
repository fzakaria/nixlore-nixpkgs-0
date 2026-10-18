From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groestlcoin: fix build with boost 1.91
Date: Sun, 18 Oct 2026 17:40:14 +0000
Message-ID: <572971.c6253037775@nixpkgs.nixlore.dev>
In-Reply-To: <572971@nixpkgs.nixlore.dev>
References: <572971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572971#issuecomment-6253037775
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey Apologies, I meant v32.0 (which is coming end of this month). Since v32.0 is the version we want to package, I’d prefer to wait until it is officially released, then update this PR directly to v32.0 and merge it. 

The Boost.MultiIndex fix is already included upstream in [this commit](https://github.com/Groestlcoin/groestlcoin/commit/0bc9d354dfd8074d1c36a891a69b6585a8775c65), so the separate Boost patch should not be needed for v32.0. 

Could we hold off until that release is available?

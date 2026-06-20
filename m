From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix-build on musl
Date: Sat, 20 Jun 2026 12:22:46 +0000
Message-ID: <533444.c4757760436@nixpkgs.nixlore.dev>
In-Reply-To: <533444@nixpkgs.nixlore.dev>
References: <533444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533444#issuecomment-4757760436
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt, yeah I completely agree. To be honest with you I'm not sure why void or alpine haven't upstreamed any patches? I mean maybe they've tried and haven't had success but I find that a little unlikely given the majority of them are extremely non-controversial. Anyways I'm not sure if it means much but I am committed to maintaining firefox support on musl as I will be using it for the forseeable future, and will definitely look into upstreaming patches. Support it's going to be as good as with glibc as it won't be tested by hydra and whatnot but I'll keep it chugging along hopefully.

I feel the `single-threaded-header.patch‎` patch will be a good place to start as I wrote it myself and saw an open issue on their bugzilla instance for the same issue, so I can get working on that if it's sufficient for you?

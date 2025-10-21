From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Tue, 21 Oct 2025 15:45:22 +0000
Message-ID: <453889.c3427345534@nixpkgs.nixlore.dev>
In-Reply-To: <453889@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#issuecomment-3427345534
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so, but there seems to be some test failures that I'm looking into, namely:

- ~basic~ flaky
- ~basic(C.UTF-8)~ flaky
- ~basic(shcomp)~ flaky
- bracket
- bracket(C.UTF-8)
- bracket(shcomp)
- ~sigchld~ flaky
- ~sigchld(shcomp)~ flaky
- ~signal(shcomp)~ flaky

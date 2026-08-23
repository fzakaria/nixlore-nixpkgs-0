From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: replace struct hack with flexible array + enable tests
Date: Sun, 23 Aug 2026 00:15:29 +0000
Message-ID: <545141.c5383321690@nixpkgs.nixlore.dev>
In-Reply-To: <545141@nixpkgs.nixlore.dev>
References: <545141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545141#issuecomment-5383321690
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran passthru.tests for both `mariadb.client` and `saunafs`. `saunafs` passes fine but `mariadb.client` times out on my machine... Tried `master`'s `mariadb.client` test, same thing. I'll try rerunning with `-j1`

EDIT: Also timed out :(

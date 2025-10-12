From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 10:54:13 +0000
Message-ID: <451098.c3394159966@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#issuecomment-3394159966
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0, thank you very much for your detailed and helpful review!
I really appreciate this.

I answered most of your inline comments and want to add the following:

Regarding the licenses:
I've used free for those that don't have a explicitely named license in the repo.
I would like to keep that to avoid confusion.
But if it should be changed, I can definitely do that.

I will put the pingus changes at the end of the commits.
I just didn't change the order while working on this pr.

Oh, I forgot to add:
`$ ./result/bin/pingus --version` outputs "Pingus unknown-version"

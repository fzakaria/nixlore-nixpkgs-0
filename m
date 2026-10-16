From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 16:55:51 +0000
Message-ID: <573955.c6220473147@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6220473147
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think the arm64 support is pretty solid. We've been using it for 6 months and have no open issues that we're aware of right now with miscompilation etc.

Nice, that you've come over! That is good to know! I will try to set up an ARM64 VM to run the tests. How about ARM32 support?

While you are here @mrjbq7, I'd like your comment on the test selection in `wrapper.nix`. I picked `zealot-core-vocabs` and disabled tests that need networking or otherwise run against be build sandbox. Could the coverage be improved without becoming a constant maintenance burden?

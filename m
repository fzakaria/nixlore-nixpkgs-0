From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.8.3 -> 1.9.0
Date: Sun, 23 Aug 2026 20:22:33 +0000
Message-ID: <555763.c5388266284@nixpkgs.nixlore.dev>
In-Reply-To: <555763@nixpkgs.nixlore.dev>
References: <555763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555763#issuecomment-5388266284
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0hax Thank you!

Changelog: https://github.com/matrix-construct/tuwunel/releases/tag/v1.9.0

What I checked:
- Ran the tests locally on master on x86-64,
- Rebased to 26.05 and deployed to an aarch64 machine.  The server started fine.  The changelog mentions the first startup taking longer and I can see that the migrations ran, but they completed in <1s for me.

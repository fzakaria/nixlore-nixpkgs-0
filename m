From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Tue, 03 Nov 2026 20:22:10 +0000
Message-ID: <567684.c6614550422@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#issuecomment-6614550422
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With mistralai marked as broken, oterm failed to build. So I conditionally disabled 2 tests in mistralai that required mcp2 and nixpkgs-review ran well on my machine (result above) (after rebasing on current master).

I started nixpkgs-review-gha, but it's having trouble picking up workers for darwin architectures so I don't think it will post anything.

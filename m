From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Thu, 12 Feb 2026 17:35:42 +0000
Message-ID: <476372.c3892358507@nixpkgs.nixlore.dev>
In-Reply-To: <476372@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#issuecomment-3892358507
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... from #489844 I see that I was incorrect. So we have two choices:

1. I update this PR to disable the automatic update script for the VS Code extension, so in the future @r-ryantm doesn't open PRs like #489844
2. We simply close this PR and accept @r-ryantm updating both packages separately, and specifically reopen and merge #489164

@ethancedwards8 @SuperSandro2000 any preferences?

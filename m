From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Qt6: enable MinGW cross-compilation
Date: Thu, 08 Jan 2026 16:21:40 +0000
Message-ID: <478115.r3640202893@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115#pullrequestreview-3640202893
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This depends on https://github.com/NixOS/nixpkgs/pull/476638 and shares the same problems I raised on that PR. Some of the changes here make sense, but many of them seem like things that should be fixed on the level of build support code or sent upstream, and some of them are adding or changing things just because MSYS2 packaging does. This PR is going to be very difficult to review in this state.

The blocking reviews https://github.com/NixOS/nixpkgs/pull/476281#pullrequestreview-3623524773 and https://github.com/NixOS/nixpkgs/pull/476638#pullrequestreview-3624862073 haven’t been addressed despite PRs depending on them continuing to be opened afterwards. Do you intend to engage with the reviews being left on your PRs? I must admit this is beginning to feel a bit like write‐only LLM spam.

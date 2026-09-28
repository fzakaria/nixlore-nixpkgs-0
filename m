From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: convert more to TypeScript
Date: Mon, 28 Sep 2026 12:05:25 +0000
Message-ID: <567584.r5336018156@nixpkgs.nixlore.dev>
In-Reply-To: <567584@nixpkgs.nixlore.dev>
References: <567584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567584#pullrequestreview-5336018156
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked over the diff, and looked through the resulting files locally with a LSP.

Thanks for continuing to work on this migration!

I didn't see any issues, although I wonder if it'd be generally better to avoid importing types "inline" rather than creating type-aliases or top-level imports. Do you have a strong opinion?

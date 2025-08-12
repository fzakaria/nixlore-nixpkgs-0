From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 1.99.1 -> 1.99.9
Date: Tue, 12 Aug 2025 05:26:54 +0000
Message-ID: <432888.c3177755711@nixpkgs.nixlore.dev>
In-Reply-To: <432888@nixpkgs.nixlore.dev>
References: <432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432888#issuecomment-3177755711
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada, `1.99.9` resolves the issue. Remaining build failures are caused by `python3Packages.accelerate` test failures, which are unrelated to the `openai` package.

I think this is ready to merge.

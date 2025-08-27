From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 16:04:45 +0000
Message-ID: <437306.c3228818796@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3228818796
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `cmake-language-server`, but I think there might be an intermittent problem where it hangs when building with multiple other packages at the same time. Likely related to my patch that disables the test timeouts.

> I think we can close my pygls draft

Oh yep, thanks for trying to tackle this too though!

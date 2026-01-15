From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: 8.1.2 -> 8.2.2
Date: Thu, 15 Jan 2026 00:26:55 +0000
Message-ID: <478821.c3752311370@nixpkgs.nixlore.dev>
In-Reply-To: <478821@nixpkgs.nixlore.dev>
References: <478821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478821#issuecomment-3752311370
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta If I interpret that correctly, only the package itself is not reproducible, right? That is kind of a known issue as JARs are suboptimal in terms of reproducibility. I've tried to improve stuff in this PR (the timestamp parameter is common practice in nixpkgs), but there might still be some remaining issues.
As long as the FODs are reproducible it should still be fine overall. I suggest using Diffoscope to compare the JARs in order to find the remaining sources of irreproducibility.

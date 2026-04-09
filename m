From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Thu, 09 Apr 2026 00:02:59 +0000
Message-ID: <505138.c4210512547@nixpkgs.nixlore.dev>
In-Reply-To: <505138@nixpkgs.nixlore.dev>
References: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138#issuecomment-4210512547
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 that's just the tests (or, well, "tests", `withExamples = true;`), at least that's what I'd assume from your output. these were already broken and I don't intend to fix them [right now] - also see the expandable block in the PR description

if this really is just from `nix-build -A imnodes`, I'm confused. it builds on my machine, no unpushed commits, `nixpkgs-review rev HEAD` is also happy

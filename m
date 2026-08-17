From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Mon, 17 Aug 2026 13:24:04 +0000
Message-ID: <553372.c5316656288@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372#issuecomment-5316656288
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say it's *enforcing* `__structuredAttrs = true`, not just enabling it.
It affects not only `passAsFile` but also `postBuild` commands.

Have you assessed the impact to derived build helpers (e.g., `makeShellApplicaton`) and packaging using `postBuild`?

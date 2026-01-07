From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: prepare Rust packages for structuredAttrs by fixing checkFlags
Date: Wed, 07 Jan 2026 19:58:32 +0000
Message-ID: <472429.c3720537055@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429#issuecomment-3720537055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It almost seems like a good idea to introduce a separate `skippedTests` derivation parameter to avoid the implementation detail of the `--skip=` flag, especially in view of how `useNextest = true;` handles things.

Agreed, although this doesn't need to block this PR. Diff LGTM.

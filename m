From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 10 Jun 2026 14:24:46 +0000
Message-ID: <498938.c4671268821@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-4671268821
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with this PR stacked on master instead of staging

Off-topic: if there are no conflicts, I often base PRs on nixpkgs-unstable (or sometimes, a common merge-base with master) to make local testing easier. Avoids needing to create temporary "rebased onto master" branches for testing.

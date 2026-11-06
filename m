From: "yorha-operator" <yorha-operator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mistral-vibe: security issues < 3.0.3
Date: Fri, 06 Nov 2026 14:25:38 +0000
Message-ID: <583733.c6687123137@nixpkgs.nixlore.dev>
In-Reply-To: <583733@nixpkgs.nixlore.dev>
References: <583733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583733#issuecomment-6687123137
X-GitHub-Login: yorha-operator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: master carries mistral-vibe 3.0.4 since #581376 (merged 2026-11-01). That satisfies the version floor from this advisory, since the upstream fixes landed in 3.0.3. The automated backport to release-26.05 hit cherry-pick conflicts (nixpkgs-ci note on #581376), so a manual backport for the stable branch is still pending. nixpkgs-unstable is patched via the 3.0.4 bump.

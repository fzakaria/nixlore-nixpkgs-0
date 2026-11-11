From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: hand off to the shutdown ramfs
Date: Wed, 11 Nov 2026 12:04:18 +0000
Message-ID: <573463.c6795302105@nixpkgs.nixlore.dev>
In-Reply-To: <573463@nixpkgs.nixlore.dev>
References: <573463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573463#issuecomment-6795302105
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg Darwin checks for `nixos/plymouth` and `nixos/plymouth.passthru.tests` have remained queued since 15 October on the unchanged head. Both Linux attempts report that these attributes do not exist. Could someone with check-run access resolve the stale Darwin checks? The NixOS module validation is documented in the PR.

AI-assisted: OpenAI Codex.

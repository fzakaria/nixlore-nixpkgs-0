From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.7.8 -> 3.7.10
Date: Mon, 03 Aug 2026 14:43:42 +0000
Message-ID: <547789.c5167845136@nixpkgs.nixlore.dev>
In-Reply-To: <547789@nixpkgs.nixlore.dev>
References: <547789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547789#issuecomment-5167845136
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, this update fixes [GHSA-3ccp-42pg-hgv6](https://github.com/traefik/traefik/security/advisories/GHSA-3ccp-42pg-hgv6) (high), which affects the Traefik 3.7 line through 3.7.8. Version 3.7.10 also fixes [GHSA-fgjj-px3w-67xx](https://github.com/traefik/traefik/security/advisories/GHSA-fgjj-px3w-67xx) (high), [GHSA-62fc-8686-hfmq](https://github.com/traefik/traefik/security/advisories/GHSA-62fc-8686-hfmq) (medium), and [GHSA-6765-c87h-8mrf](https://github.com/traefik/traefik/security/advisories/GHSA-6765-c87h-8mrf) (low).

Both `master` and `release-26.05` currently package the affected 3.7.8, so the `1.severity: security` and `backport release-26.05` labels look appropriate.

Assisted-by: OpenAI Codex (GPT-5)

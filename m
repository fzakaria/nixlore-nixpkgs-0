From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 17 Oct 2026 11:08:35 +0000
Message-ID: <569770.c6233182456@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6233182456
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000!

Addressed your review notes:
- Restored `env = { ... };` syntax in `opencode`.
- Inherited `maintainers` directly from `opencode.meta` in `opencode-desktop`.
- Rebased onto the latest `master`.

Both packages continue to build cleanly.

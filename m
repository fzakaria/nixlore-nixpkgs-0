From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Fri, 31 Oct 2025 00:38:28 +0000
Message-ID: <457006.c3470840476@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#issuecomment-3470840476
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `faraday-agent-dispatcher` has been broken since August.
- `python312Packages.bumps`, `python312Packages.reflex` and `python312Packages.sasmodels` on `aarch64-linux` are broken on Hydra.
- `python31{2,3}.locust` builds on Hydra on `*-darwin`.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Wed, 05 Nov 2025 22:30:01 +0000
Message-ID: <450200.c3493860644@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#issuecomment-3493860644
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that e463f5829797978e60e6ae95dfa832a319adad52 exposes build failure of `pkgsStatic.doctest` package (a `nixStatic` dependency). Proposed a possible trivial fix:
- https://github.com/NixOS/nixpkgs/pull/458967

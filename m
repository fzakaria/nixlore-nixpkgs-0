From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Sun, 17 Aug 2025 14:53:21 +0000
Message-ID: <433749.c3194437432@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3194437432
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I think here we have an example where a `staging` PR fails «no PR failures» due to the docs build being cancelled due to timeout, a not-so-surprising thing to happen on `staging` — what is the case where «cancelled» should actually be treated as hard-failure in this workflow?

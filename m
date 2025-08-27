From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 17:47:32 +0000
Message-ID: <437567.c3229161237@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3229161237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what i know hydra does not build passthru and ci does not check it so that would mean that the man pages would no longer be tested and build by hydra and ci.

Ah, of course. That's probably why @sternenseemann wrote:

> Should (also) be a separate package, compare e.g. clang-man-pages.

Understood, now :)

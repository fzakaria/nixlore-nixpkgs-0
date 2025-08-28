From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 11:20:26 +0000
Message-ID: <437867.r3164430441@nixpkgs.nixlore.dev>
In-Reply-To: <437867@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867#pullrequestreview-3164430441
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I spent way too long trying to figure out why `env.*` also need lazy-ifying and found out that the generic `mkDerivation` exposes `env` attributes in the result too. Nothing I can do about that without being very breaking, I suppose.

Reviewed-by: dramforever <dramforever@users.noreply.github.com>

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.authlib: 1.6.6 -> 1.6.7
Date: Sun, 08 Mar 2026 19:22:11 +0000
Message-ID: <497852.c4019824852@nixpkgs.nixlore.dev>
In-Reply-To: <497852@nixpkgs.nixlore.dev>
References: <497852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497852#issuecomment-4019824852
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why didn't we update to 1.6.9?

I mostly wanted to fix https://github.com/authlib/authlib/security/advisories/GHSA-7wc2-qxgw-g8gg, which is done by bumping to 1.6.7.

I didn't check there's more versions since then, and their diff.

But https://github.com/authlib/authlib/compare/v1.6.7...v1.6.9 looks small, happy to review a PR.

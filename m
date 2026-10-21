From: "hannob" <hannob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: vendored CA PEM bundles
Date: Wed, 21 Oct 2026 07:08:27 +0000
Message-ID: <576541.c6310217087@nixpkgs.nixlore.dev>
In-Reply-To: <576541@nixpkgs.nixlore.dev>
References: <576541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576541#issuecomment-6310217087
X-GitHub-Login: hannob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to point out: many of the "stale" bundles contain the old Comodo root ("Comodo AAA Services root") that cross-signed the compromised eMudhra certificates. So those are affected as well.

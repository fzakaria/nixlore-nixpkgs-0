From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] redis: 8.6.3 -> 8.8.0
Date: Wed, 27 May 2026 12:50:04 +0000
Message-ID: <524824.c4554637733@nixpkgs.nixlore.dev>
In-Reply-To: <524824@nixpkgs.nixlore.dev>
References: <524824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524824#issuecomment-4554637733
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is acceptable for release. The changes are major but not in a breaking way it seems. This should make updating redis more easy as the version would be in sync  with `master`. On the other hand redis 8.6 is still getting patches and security updates for a while. Both is fine with me.

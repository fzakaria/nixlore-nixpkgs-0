From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] c-ares: fix IPv6 link-local DNS server support
Date: Sun, 28 Dec 2025 03:41:48 +0000
Message-ID: <462883.c3694422590@nixpkgs.nixlore.dev>
In-Reply-To: <462883@nixpkgs.nixlore.dev>
References: <462883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462883#issuecomment-3694422590
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke c-ares, because it was updated to version 1.34.6 in #472260. The patch that this PR adds (https://github.com/c-ares/c-ares/commit/0fbeb87f65ad9e9e6cead10d778291db71489f34) is included in version 1.34.6.

Revert PR at #474713

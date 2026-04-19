From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-guest: add virtiofs
Date: Sun, 19 Apr 2026 11:19:21 +0000
Message-ID: <510241.r4135871034@nixpkgs.nixlore.dev>
In-Reply-To: <510241@nixpkgs.nixlore.dev>
References: <510241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510241#pullrequestreview-4135871034
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.
Maybe one thing to check: the additional module increases the size of the initrd. We should make sure to check that this doesn't break any other tests, which rely on a fixed-size initrd.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add option to limit scrub throughput
Date: Tue, 14 Oct 2025 02:50:44 +0000
Message-ID: <447954.c3399916673@nixpkgs.nixlore.dev>
In-Reply-To: <447954@nixpkgs.nixlore.dev>
References: <447954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447954#issuecomment-3399916673
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> catch old kernels that don't support the limit?

According to `btrfs-scrub(8)`, it seems like it was introduced in 5.14. That's probably old enough that we don't need to deal with it here unless someone asks.

> support different limits depending on filesystem/device...?

Can probably be added in another PR if needed/wanted

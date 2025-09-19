From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Fri, 19 Sep 2025 13:15:33 +0000
Message-ID: <440943.c3312159582@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3312159582
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently no modules require type merging of `types.ipv4` and `types.ipv6`, because these types do not exist, furthermore, type merging is rare, especially when the type is a primitive type, where probably `enum` is the only exception. (You can have a design pattern where that's useful, but few people think in that pattern)

Value merging seems already implemented correctly by inheriting `merge` from `str`.

`freeformType` is unrelated to the merging questions.

We don't need to quantify any of this with numbers.

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing: migrate to remove PCRE usage
Date: Tue, 18 Aug 2026 15:13:16 +0000
Message-ID: <553268.r4962666702@nixpkgs.nixlore.dev>
In-Reply-To: <553268@nixpkgs.nixlore.dev>
References: <553268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553268#pullrequestreview-4962666702
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on a `x86_64-linux` machine, after cherry-picking [the sole commit](https://github.com/NixOS/nixpkgs/pull/553268/commits/74c42c53fc19df102844c61bcbfa52b73da42c91) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/ec2d622de0773551768cf98f3fc50cbcc003b9c5): `nixosTests.printing-{serivce,socket}{,-notcp}` build/pass.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

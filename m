From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 08:51:15 +0000
Message-ID: <479944.c3748466929@nixpkgs.nixlore.dev>
In-Reply-To: <479944@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#issuecomment-3748466929
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, I think it should be enough to test the consistence between two network backends for `virtualOwne`, i.e., testing tap/tun device's owner is `-1` in both network backends.

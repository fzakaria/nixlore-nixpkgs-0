From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] config.{allow,block}listedLicenses: fixups
Date: Thu, 30 Oct 2025 23:25:21 +0000
Message-ID: <457038.c3470694553@nixpkgs.nixlore.dev>
In-Reply-To: <457038@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038#issuecomment-3470694553
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having done a bit of digging into why this is causing infinite recursion (I got nerd-sniped by the "for reasons which aren't immediately clear" comment...) I've identified the problem and proposed a somewhat scarier but possibly more "correct" fix at #457120.

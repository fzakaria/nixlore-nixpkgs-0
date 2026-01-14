From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 07:46:11 +0000
Message-ID: <479944.c3748249964@nixpkgs.nixlore.dev>
In-Reply-To: <479944@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#issuecomment-3748249964
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can add a use of virtualOwner in nixosTests.networking.*.virtual?

`nixosTests.networking.{networkd,scripted}.virtual` currently is testing `virtualOwner = "root"` (default value).  Could you elaborate what you are suggesting?  Change the tested `virtualOwner` value from `"root"` to `null`? Adding another `virtualOwner` value `null` to the test?

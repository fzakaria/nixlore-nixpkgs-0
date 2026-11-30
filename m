From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: don't create empty emergency.service unit
Date: Mon, 30 Nov 2026 15:59:55 +0000
Message-ID: <583386.rc4741804973@nixpkgs.nixlore.dev>
In-Reply-To: <583386.rc4729122268@nixpkgs.nixlore.dev>
References: <583386@nixpkgs.nixlore.dev> <583386.rc4729122268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583386#discussion_r4741804973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix

But it could be that we might need to check with suppressedUnits but I didn't test that and I frankly do not know what the design idea behind it is and if we are supposed to do this or not. Sounds like some escape hatch that is not generally used that often.

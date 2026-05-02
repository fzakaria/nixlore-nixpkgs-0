From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {linuxPackages.,}drbd: migrate to by-name, modernize derivation
Date: Sat, 02 May 2026 14:13:56 +0000
Message-ID: <512105.c4363999705@nixpkgs.nixlore.dev>
In-Reply-To: <512105@nixpkgs.nixlore.dev>
References: <512105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512105#issuecomment-4363999705
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modernize steps look good, i'm just not sure if the package should be moved from `os-specific` to `by-name` because DRBD is Linux specific software. @SuperSandro2000 what do you think?

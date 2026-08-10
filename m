From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: fix build, 2.4.3 -> 2.4.5
Date: Mon, 10 Aug 2026 08:57:12 +0000
Message-ID: <548263.rc3748020618@nixpkgs.nixlore.dev>
In-Reply-To: <548263.patch.4e50f62e4d74@nixpkgs.nixlore.dev>
References: <548263@nixpkgs.nixlore.dev> <548263.patch.4e50f62e4d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548263#discussion_r3748020618
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix

asn1crypto is missing from the dependencies, is that on purpose?
https://github.com/f-droid/fdroidserver/blob/2.4.5/setup.py#L92

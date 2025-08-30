From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Sat, 30 Aug 2025 01:12:51 +0000
Message-ID: <437373.rc2311716857@nixpkgs.nixlore.dev>
In-Reply-To: <437373.rc2311671032@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.rc2311671032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2311716857
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix

Unfortunately, it  initializes a global variable `mediafiles` in  https://github.com/ratoaq2/knowit/blob/f6f1dd09bd9ce2e5f5ee35d823f05c24c5601234/tests/__init__.py#L151 that requires the  network (https://github.com/ratoaq2/knowit/blob/f6f1dd09bd9ce2e5f5ee35d823f05c24c5601234/tests/__init__.py#L106).

I don't know how to resolve this.

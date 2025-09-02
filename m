From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: 2.28.4 -> 2.28.5
Date: Tue, 02 Sep 2025 21:39:34 +0000
Message-ID: <439645.c3246887774@nixpkgs.nixlore.dev>
In-Reply-To: <439645@nixpkgs.nixlore.dev>
References: <439645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439645#issuecomment-3246887774
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The componentized builds gate static builds to Linux:

https://github.com/NixOS/nixpkgs/blob/b9e01c0dc4c491cf71ee37403718d73a6e49a612/pkgs/tools/package-management/nix/tests.nix#L58-L66

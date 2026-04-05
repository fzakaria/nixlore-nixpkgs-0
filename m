From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diceware: fix test failure with python 3.14
Date: Sun, 05 Apr 2026 16:16:02 +0000
Message-ID: <506693.c4189130679@nixpkgs.nixlore.dev>
In-Reply-To: <506693@nixpkgs.nixlore.dev>
References: <506693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506693#issuecomment-4189130679
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can add `includes = [ "diceware/__init__.py" ];` because `hunks` applies to every file in the patch and it's a bit confusing with a multi-file patch.

Otherwise LGTM.

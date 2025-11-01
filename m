From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddleocr: 3.2.0 -> 3.3.1
Date: Sat, 01 Nov 2025 15:03:25 +0000
Message-ID: <457395.c3476441803@nixpkgs.nixlore.dev>
In-Reply-To: <457395@nixpkgs.nixlore.dev>
References: <457395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457395#issuecomment-3476441803
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paddleocr-3.3.1 doesn't work because it depends on paddlex-3.3.5 which depends on `modelscope` which is not packages for nix and is only right now available in an in-progress pull request https://github.com/NixOS/nixpkgs/pull/456329

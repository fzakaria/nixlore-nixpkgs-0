From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlex: 3.1.4 -> 3.3.5
Date: Sat, 01 Nov 2025 15:00:01 +0000
Message-ID: <455321.c3476439171@nixpkgs.nixlore.dev>
In-Reply-To: <455321@nixpkgs.nixlore.dev>
References: <455321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455321#issuecomment-3476439171
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is paddlex actually working?

paddlex has a dependency on `modelscope` (see [here](https://github.com/PaddlePaddle/PaddleX/blob/release/3.3/setup.py) which is not packaged for nix.

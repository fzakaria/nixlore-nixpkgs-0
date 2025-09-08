From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Mon, 08 Sep 2025 18:42:38 +0000
Message-ID: <440688.c3267480181@nixpkgs.nixlore.dev>
In-Reply-To: <440688@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#issuecomment-3267480181
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the python library still build for the other python versions then?

nixpkgs-review only check for the "main" ones, which are currently 3.12 and 3.13 (default). you can test other Python versions while building `python3*Packages.colorize-pinyin`

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.261.03 -> 535.274.02
Date: Sun, 30 Nov 2025 21:15:19 +0000
Message-ID: <451618.c3593417444@nixpkgs.nixlore.dev>
In-Reply-To: <451618@nixpkgs.nixlore.dev>
References: <451618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451618#issuecomment-3593417444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah OK :). I tested it with `open = false;` and things seem to work OK - I see it functional in `nvtop` and I tested a program that uses the GPU via cudatoolkit.

So to summarize, I won't mind dropping this legacy driver.

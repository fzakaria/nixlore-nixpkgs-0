From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 21:58:12 +0000
Message-ID: <431973.c3235067423@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3235067423
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I was getting confused over it being python version specific, but it isn't, it passes on 3.13 because depyf has all tests off on that version. /facepalm

https://github.com/NixOS/nixpkgs/blob/db0c92699e743f1fe917786b42be754657b79af7/pkgs/development/python-modules/depyf/default.nix#L75C3-L75C37

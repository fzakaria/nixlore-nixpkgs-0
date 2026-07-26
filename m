From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Sun, 26 Jul 2026 07:38:14 +0000
Message-ID: <545869.c5082569455@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5082569455
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am omitting the package `briefcase` (dev dependency used for the installer) which is causing some tests to fail. I made a patch that ignores the entire file `qt/test/test_installer.py`. `disabledTestPaths` was being ignored for some reason, so I had to make a patch.

From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.otcextensions: 0.34.3 -> 0.34.4
Date: Fri, 31 Jul 2026 13:22:37 +0000
Message-ID: <543094.c5143320589@nixpkgs.nixlore.dev>
In-Reply-To: <543094@nixpkgs.nixlore.dev>
References: <543094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543094#issuecomment-5143320589
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonMetadataCheckPhase` was failing for this package for the same reason as in issue #546708

Renamed `python3Packages.python-otcextensions` to `python3Packages.otcextensions` so the package name matches the one defined in upstream `setup.cfg`

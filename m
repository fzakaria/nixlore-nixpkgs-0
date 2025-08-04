From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.findpython: 0.6.3 -> 0.7.0
Date: Mon, 04 Aug 2025 11:36:07 +0000
Message-ID: <430749.c3150247292@nixpkgs.nixlore.dev>
In-Reply-To: <430749@nixpkgs.nixlore.dev>
References: <430749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430749#issuecomment-3150247292
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like updating the `pdm` package to the latest version adds support for `finpython-0.7.0`.
As for `poetry`, I seems like just adding `findpython` to `pythonRelaxDeps` works fine.

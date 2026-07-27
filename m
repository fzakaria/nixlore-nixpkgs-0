From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.checksumdir: fix build by switching to poetry-core
Date: Mon, 27 Jul 2026 23:17:16 +0000
Message-ID: <546402.c5097906254@nixpkgs.nixlore.dev>
In-Reply-To: <546402@nixpkgs.nixlore.dev>
References: <546402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546402#issuecomment-5097906254
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the package still broken after this fix because of [to-mc/checksumdir#23](https://github.com/to-mc/checksumdir/pull/23)?

Turns out the changes in that PR were merged already in to-mc/checksumdir#30. That's why the package was building fine.

From: "womeier" <womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.CertiRocq fix dependency
Date: Tue, 13 Oct 2026 12:10:36 +0000
Message-ID: <573561.c6145230073@nixpkgs.nixlore.dev>
In-Reply-To: <573561@nixpkgs.nixlore.dev>
References: <573561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573561#issuecomment-6145230073
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a mistake in https://github.com/NixOS/nixpkgs/pull/573363
The order does matter because CertiRocq 9.1 needs version 2.2.0.
I somehow missed that the coq-nix-toolbox didn't generate a job for CertiRocq anymore.

Sorry about that, this should be good now. The coq-nix-toolbox is green and does include the CertiRocq job again.

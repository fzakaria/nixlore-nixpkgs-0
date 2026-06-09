From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: missing link numbering
Date: Tue, 09 Jun 2026 20:13:54 +0000
Message-ID: <530031.c4663626315@nixpkgs.nixlore.dev>
In-Reply-To: <530031@nixpkgs.nixlore.dev>
References: <530031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530031#issuecomment-4663626315
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that cherry-picking [`a0ee897` (#511330)](https://github.com/NixOS/nixpkgs/pull/511330/changes/a0ee89704420278abb4c28c7b974500b0d19d39c) fixes this issue for me, so this will probably be fixed in master with the next staging merge (I haven't tested directly on staging due to prohibitively long build times).

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capacities: 1.65.13 -> 1.68.2
Date: Mon, 13 Jul 2026 15:57:54 +0000
Message-ID: <538246.c4959920311@nixpkgs.nixlore.dev>
In-Reply-To: <538246@nixpkgs.nixlore.dev>
References: <538246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538246#issuecomment-4959920311
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, unfree packages are not cached by hydra, so the FOD has to be externally reproducible.
Perhaps consider making the archive url in a `passthru.updateScript`? With `grep` i found `pkgs/by-name/an/anyk/update.py` as an example to consider

From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sat, 20 Jun 2026 18:50:25 +0000
Message-ID: <528966.c4759653696@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4759653696
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call — I've renamed the package to `traceway-cli`. The current Traceway server is container-based rather than a Nix-packageable binary, so there's no `traceway` server package today, but reserving the bare `traceway` attribute this way future-proofs us in case that changes.

Note that the installed executable is still `traceway` (and `mainProgram` reflects that), since that's the name upstream uses on their official site — only the nixpkgs attribute/package name changed to `traceway-cli`.

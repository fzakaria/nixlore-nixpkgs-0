From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Tue, 14 Apr 2026 07:46:24 +0000
Message-ID: <494879.c4242121949@nixpkgs.nixlore.dev>
In-Reply-To: <494879@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879#issuecomment-4242121949
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI (nixpkgs-vet) wants `__structuredAttrs = true` but I don't understand what it does, and the documentation is missing on this (had to go to https://github.com/NixOS/nix/issues/7429 then https://github.com/NixOS/nix/pull/7714 to find something, but it's not helpful at all why it's **required** in the CI)

I tend to not write code that I don't understand, hopefully someone can help me understand ?

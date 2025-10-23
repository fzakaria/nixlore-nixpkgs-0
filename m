From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parcellite: drop
Date: Thu, 23 Oct 2025 12:54:09 +0000
Message-ID: <448320.c3436767844@nixpkgs.nixlore.dev>
In-Reply-To: <448320@nixpkgs.nixlore.dev>
References: <448320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448320#issuecomment-3436767844
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet in the merge queue tells me that there is still an attribute in all-packages.nix for it. But I can't find it. That error message is confusing, but the merge commit tells the story: https://github.com/NixOS/nixpkgs/commit/415bf47727a35f6dac713ca64a689323d64b7b1b

This was moved to by-name in the meantime, and while it doesn't create a merge conflict, the drop is only very partially applied. This needs a rebase.

From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: 0-unstable-2025-01-21 -> 0-unstable-2026-02-21
Date: Wed, 04 Mar 2026 19:35:00 +0000
Message-ID: <495323.c3999782037@nixpkgs.nixlore.dev>
In-Reply-To: <495323@nixpkgs.nixlore.dev>
References: <495323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495323#issuecomment-3999782037
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage ok I tracked down the hash mismatch to /nix/store paths in the deps tarballs

Aren't FODs disallowed to reference store paths? Well, in a way that's clearly visible to Nix that is.
How did they sneak in?

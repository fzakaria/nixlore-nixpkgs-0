From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Tue, 05 May 2026 12:58:58 +0000
Message-ID: <516228.c4379445713@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4379445713
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lsb-release should not be available inside the nix sandbox, it shouldn't matter if it exists outside. I would suspect this is an issue with nix or the nix configuration. You said you tried this with vanilla Nix and your config?

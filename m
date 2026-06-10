From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elephant: services.elephant.enable = true; doesn't launch elephant
Date: Wed, 10 Jun 2026 14:16:15 +0000
Message-ID: <530379.c4671191996@nixpkgs.nixlore.dev>
In-Reply-To: <530379@nixpkgs.nixlore.dev>
References: <530379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530379#issuecomment-4671191996
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elephant is a user service, not a system service. Try removing `sudo` and adding `--user`.

https://github.com/NixOS/nixpkgs/blob/bd0ff2d3eac24699c3664d5966b9ef36f388e2ca/nixos/modules/services/misc/elephant.nix#L19

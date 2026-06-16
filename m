From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flake-based nix build error in python3.12-doc blocks build even with --keep-going
Date: Tue, 16 Jun 2026 02:43:11 +0000
Message-ID: <529084.c4714353842@nixpkgs.nixlore.dev>
In-Reply-To: <529084@nixpkgs.nixlore.dev>
References: <529084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529084#issuecomment-4714353842
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build`

But that output is not from `nix build`, is it? It’s from nix-output-monitor. Try with actual `nix build`, nix-output-monitor has some bugs with how it handles failures in some cases.

> My issue is that other packages have not been built for 14 hours after this one failed. I have the --keep-going flag, which means other builds must proceed after a failure, and this worked this way before.

This does not appear to be a Nixpkgs bug, `nix` is not Nixpkgs, and `nom` certainly is not either.

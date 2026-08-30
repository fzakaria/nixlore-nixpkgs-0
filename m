From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmail: 6.6.6 -> 6.6.7
Date: Sun, 30 Aug 2026 15:45:26 +0000
Message-ID: <557864.c5469662005@nixpkgs.nixlore.dev>
In-Reply-To: <557864@nixpkgs.nixlore.dev>
References: <557864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557864#issuecomment-5469662005
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested on x86_64-linux (NixOS, Nix 2.35.1):

  - fetchmail 6.6.7 builds cleanly from this PR — both the source
    derivation and the package derivation, exit 0, no build failures.

  Note: I built the package directly rather than running the full
  `nixpkgs-review` report, so this covers `fetchmail` itself and not any
  reverse dependencies.

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add deprecation warning
Date: Sun, 28 Jun 2026 18:16:10 +0000
Message-ID: <536382.c4826974503@nixpkgs.nixlore.dev>
In-Reply-To: <536382@nixpkgs.nixlore.dev>
References: <536382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536382#issuecomment-4826974503
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh. Do I need to modify https://github.com/NixOS/nixpkgs/blob/a3c4f75762353302bb3167b84446e50666ec5b67/pkgs/top-level/nixpkgs-basic-release-checks.nix to add a deprecation warning? (I thought this would be easy!)

TIL we now have `meta.problems.removal`, I switched to that.

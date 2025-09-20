From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipp: fix 25.08.0 hash from #438905
Date: Sat, 20 Sep 2025 20:34:27 +0000
Message-ID: <444684.c3315243747@nixpkgs.nixlore.dev>
In-Reply-To: <444684@nixpkgs.nixlore.dev>
References: <444684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444684#issuecomment-3315243747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, the commit message prefix should be an attribute path: `python3.pkgs.scipp:` or `python3Packages:`. This detail should also be written somewhere in the docs.

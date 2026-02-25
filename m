From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guake build error: sphinx-9.1.0 not supported for interpreter python3.11
Date: Wed, 25 Feb 2026 07:25:43 +0000
Message-ID: <493913.c3957347845@nixpkgs.nixlore.dev>
In-Reply-To: <493913@nixpkgs.nixlore.dev>
References: <493913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493913#issuecomment-3957347845
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping the Python version for the derivation results in this error resurfacing: https://github.com/NixOS/nixpkgs/issues/330913

I.E. updating all packages from `python311` to `python314` or `python312` the build completes but no executable is produced

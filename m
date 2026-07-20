From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Mon, 20 Jul 2026 20:59:55 +0000
Message-ID: <541691.c5027227702@nixpkgs.nixlore.dev>
In-Reply-To: <541691@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#issuecomment-5027227702
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, considering the migration from setup.py to pyproject.toml  seemed quite simple I didn't actually test executing 4.0.1 in that nixpkgs PR.

Can you open a PR reverting f6a8557194015f5152637b00d17232ccb302f60e (the bump from 4.0.0 to 4.0.1)? That still has `version.py` in the artifacts released on pypi.

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Fri, 24 Apr 2026 13:43:13 +0000
Message-ID: <513019.c4313648120@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4313648120
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm new to Nix and don't know how many binaries should be `codesign`ed.

Haven't look into this in details, but I think it might work if you add overrides for fish and/or zsh, or just force them to rebuild locally as in https://github.com/NixOS/nixpkgs/issues/507531.

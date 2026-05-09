From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Sat, 09 May 2026 21:09:07 +0000
Message-ID: <514839.c4413676787@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4413676787
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can test both, but I apparently have to build a *substantial* amount of dependencies to do so (including perl and python, according to `nom build github:thiagokokada/nixpkgs/groff-revert-problematic-commit#man`), so it might take a bit.

It does indeed look to me like any PR targeting staging will now not land in time for the release.

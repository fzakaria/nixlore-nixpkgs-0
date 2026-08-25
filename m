From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: allow overriding generated package more easily
Date: Tue, 25 Aug 2026 14:07:16 +0000
Message-ID: <553339.r5019879923@nixpkgs.nixlore.dev>
In-Reply-To: <553339@nixpkgs.nixlore.dev>
References: <553339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553339#pullrequestreview-5019879923
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a bit ad-hoc. But it solves a real problem and seems relatively low cost to me.

I have looked around how we solve this for other Haskell packages in nixpkgs and apparently we don’t have a good answer for this.

spago-legacy lives in by-name injects itself into non-hackage-packages.nix and then makes haskellPackages overridable. That would solve this but it is quite complicated and non-local, which I don’t like for a r-dep-less leave package like nom.

If anyone has a better idea, let me know.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>

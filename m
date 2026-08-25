From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-unrar: fix build error
Date: Tue, 25 Aug 2026 22:37:48 +0000
Message-ID: <556246.c5417805461@nixpkgs.nixlore.dev>
In-Reply-To: <556246@nixpkgs.nixlore.dev>
References: <556246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556246#issuecomment-5417805461
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing i would say is that the package should be moved into `pkgs/development/python-modules/unrar` with a proper alias set

Yeah I wasn't sure what we usually do in cases of potentially overlapping package names (in certain circumstances you could in theory have `unrar` from the main package set and `unrar` from python3Packages in the same environment)

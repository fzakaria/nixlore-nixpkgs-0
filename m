From: "danielwe" <danielwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Wed, 28 Oct 2026 20:56:59 +0000
Message-ID: <559848.c6480505277@nixpkgs.nixlore.dev>
In-Reply-To: <559848@nixpkgs.nixlore.dev>
References: <559848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559848#issuecomment-6480505277
X-GitHub-Login: danielwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

visidata 3.5 is now released and includes the fixes addressing this issue: https://github.com/saulpw/visidata/releases/tag/v3.5

Probably a good idea to reinstate `checkPhase` when the nix package is updated (re above comment).

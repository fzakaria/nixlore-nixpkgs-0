From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.scipy: revive Numpy 1 pyproject.toml substitution
Date: Mon, 02 Feb 2026 13:49:28 +0000
Message-ID: <486203.c3835237294@nixpkgs.nixlore.dev>
In-Reply-To: <486203@nixpkgs.nixlore.dev>
References: <486203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486203#issuecomment-3835237294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only works for Python 3.12 and earlier, so we'll never test this.

OK I see. Thanks for the context, I haven't thought about it. This change is mostly needed for:

https://github.com/NixOS/nixpkgs/blob/8368442cb2c52e6b7badf0467b454c461ffc981f/pkgs/development/python-modules/linien-common/default.nix#L43-L92

https://github.com/NixOS/nixpkgs/blob/8368442cb2c52e6b7badf0467b454c461ffc981f/pkgs/by-name/li/linien-gui/package.nix#L7-L14

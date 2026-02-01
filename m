From: "Tomate0613" <Tomate0613@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Ships incorrect dotnet-sdk version
Date: Sun, 01 Feb 2026 19:56:56 +0000
Message-ID: <463831.c3831870008@nixpkgs.nixlore.dev>
In-Reply-To: <463831@nixpkgs.nixlore.dev>
References: <463831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463831#issuecomment-3831870008
X-GitHub-Login: Tomate0613
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that doesn't work either, since the PATH gets prefixed with `finalAttrs.dotnet-sdk` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/godot/common.nix#L824)

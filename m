From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Wed, 25 Feb 2026 02:42:23 +0000
Message-ID: <493843.c3956374564@nixpkgs.nixlore.dev>
In-Reply-To: <493843@nixpkgs.nixlore.dev>
References: <493843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493843#issuecomment-3956374564
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao or @LunNova The `qtbase-setup-hook` appears to be referencing a `QMAKE` path that doesn't exist:

https://github.com/NixOS/nixpkgs/blob/ea7f1f06811ce7fcc81d6c6fd4213150c23edcf2/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh#L19

I think this is due to https://github.com/NixOS/nixpkgs/pull/472656 (cc @SFrijters).

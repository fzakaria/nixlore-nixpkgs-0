From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: switch to finalAttrs.contents and appimageTools.wrapType2
Date: Sun, 22 Nov 2026 13:49:12 +0000
Message-ID: <591353.c7080084646@nixpkgs.nixlore.dev>
In-Reply-To: <591353@nixpkgs.nixlore.dev>
References: <591353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591353#issuecomment-7080084646
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this only applies to `appimageTools.wrapType2`? So should this drv be changed from `stdenv.mkDerivation` if we want this?

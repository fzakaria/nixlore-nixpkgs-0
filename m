From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Fri, 13 Feb 2026 22:23:28 +0000
Message-ID: <466611.c3899865882@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#issuecomment-3899865882
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works great in my testing!

Thanks for giving it a spin!

>  My only lingering complaint is the `Processing` binary...
> I would prefer having both `Processing` and `processing`. Primarily to avoid breaking existing scripts, but also since lowercase binary names are easier to type and more idiomatic. The `freecad` derivation in nixpkgs has both; the binary is `bin/FreeCAD` but there is a `bin/freecad` symlink to `bin/FreeCAD`.

Fair enough, I adopted the symlink approach from the FreeCAD derivation so that we get both `Processing` and `processing` now.

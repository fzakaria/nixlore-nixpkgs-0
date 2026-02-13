From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Fri, 13 Feb 2026 20:43:35 +0000
Message-ID: <466611.c3899360807@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#issuecomment-3899360807
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great in my testing! My only lingering complaint is the `Processing` binary...

> Presumably this would put both processing and Processing into my environment if I were to use nix profile install nixpkgs#processing, so not sure this is desirable either. I don't have a strong opinion on this either way, but for now I just went with the meta attribute.

I would prefer having both `Processing` and `processing`. Primarily to avoid breaking existing scripts, but also since lowercase binary names are easier to type and more idiomatic. The `freecad` derivation in nixpkgs has both; the binary is `bin/FreeCAD` but there is a `bin/freecad` symlink to `bin/FreeCAD`.

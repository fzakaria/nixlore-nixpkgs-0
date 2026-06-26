From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_regexp: init at 0.5.1
Date: Fri, 26 Jun 2026 11:34:18 +0000
Message-ID: <474701.c4809214247@nixpkgs.nixlore.dev>
In-Reply-To: <474701@nixpkgs.nixlore.dev>
References: <474701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474701#issuecomment-4809214247
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to close this pull request unmerged, because:
* `ppx_regexp` is apparently no longer actively maintained
* The existing unofficial modernization patches no longer work with OCaml 5.4
* we no longer use it ourselves (we switched completely to `ppx_mikmatch` some time ago)
* I'm not aware of anyone else actively using it

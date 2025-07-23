From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Wed, 23 Jul 2025 18:31:05 +0000
Message-ID: <427813.c3109681570@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3109681570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

webkitgtk_4_0 also depends on libsoup_2_4. Can we remove that dependency? Otherwise gnucash would be no longer usable which would be a shame.

Also I think we need to touch https://github.com/NixOS/nixpkgs/blob/a421ac6595024edcfbb1ef950a3712b89161c359/pkgs/top-level/release-small.nix#L171

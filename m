From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: nondeterministic NT_GNU_BUILD_ID in qt/kde packages
Date: Wed, 21 Jan 2026 00:36:39 +0000
Message-ID: <436703.c3775589590@nixpkgs.nixlore.dev>
In-Reply-To: <436703@nixpkgs.nixlore.dev>
References: <436703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436703#issuecomment-3775589590
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in https://reproducibility.nixos.social/evaluations/5/e4bae1bd10c9, the difference between the qtbase-6 that is reproducible and the one that isn't is that the one that isn't has `-DINSTALL_TRANSLATIONSDIR=/nix/store/biag9071pf8wzxzipygrqn51x2s37fhh-qttranslations-6.10.1/translations`. Possibly nothing/coincidence but something I noticed.

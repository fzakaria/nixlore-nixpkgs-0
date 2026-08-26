From: "hpenney2" <hpenney2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-studio-plugins.obs-shaderfilter
Date: Wed, 26 Aug 2026 21:09:44 +0000
Message-ID: <556310.c5431149430@nixpkgs.nixlore.dev>
In-Reply-To: <556310@nixpkgs.nixlore.dev>
References: <556310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556310#issuecomment-5431149430
X-GitHub-Login: hpenney2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue occurs with `obs-move-transition` and `obs-dvd-screensaver`. Move Transition has a fix as of https://github.com/exeldro/obs-move-transition/commit/06311ee01d7f436a67b9ca562c41e3bba4f4770f (and so does `obs-shaderfilter`), although the latter does not.

IMO just looks like OBS version may have been bumped but plugins haven't been updated yet.
Related: #556032

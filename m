From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.41.0-unstable-2026-07-06 -> 0.44.0
Date: Wed, 22 Jul 2026 03:40:40 +0000
Message-ID: <544140.c5041581621@nixpkgs.nixlore.dev>
In-Reply-To: <544140@nixpkgs.nixlore.dev>
References: <544140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544140#issuecomment-5041581621
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As commented in the original pr, I suggest to wait 0.45.0 release for another zig deps hash update to avoid creating new a pr. IMO, it may be release recently because of the rapid release period in the past.
> 
> I hear you. My personal preference would be to get 0.44.0 into nixpkgs ASAP followed by 0.45.0 whenever upstream decides to cut that release. The existing version of the package in nixpkgs is broken in some pretty substantial ways (e.g. creating a ghostel buffer fails outright if the included evil-ghostel mode is enabled).

What about fixing the updateScript so that it can update `emacs.pkgs.ghostel.module.deps`?  I have a working patch already, will create a PR later.

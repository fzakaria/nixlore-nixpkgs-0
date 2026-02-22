From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-plugin-update: fetching Atom feeds return HTTP 404 with GitHub token
Date: Sun, 22 Feb 2026 13:00:51 +0000
Message-ID: <493019.c3940899993@nixpkgs.nixlore.dev>
In-Reply-To: <493019@nixpkgs.nixlore.dev>
References: <493019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493019#issuecomment-3940899993
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATOM XML API is undocumented and probably deprecated many years ago, one of the many reasons why we should rewrite that script

I wouldn't consider our updater script as a public API; package your custom plugins manually instead. Or use https://github.com/PerchunPak/nixpkgs/blob/vim-updater-nupd/pkgs/applications/editors/vim/plugins/utils/update.py from https://github.com/NixOS/nixpkgs/pull/380691

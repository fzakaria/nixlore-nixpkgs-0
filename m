From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-plugin-update: fetching Atom feeds return HTTP 404 with GitHub token
Date: Sun, 22 Feb 2026 13:09:12 +0000
Message-ID: <493019.c3940910608@nixpkgs.nixlore.dev>
In-Reply-To: <493019@nixpkgs.nixlore.dev>
References: <493019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493019#issuecomment-3940910608
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @PerchunPak for the quick reply

> I wouldn't consider our updater script as a public API; package your custom plugins manually instead. Or use [PerchunPak/nixpkgs@`vim-updater-nupd`/pkgs/applications/editors/vim/plugins/utils/update.py](https://github.com/PerchunPak/nixpkgs/blob/vim-updater-nupd/pkgs/applications/editors/vim/plugins/utils/update.py) from [#380691](https://github.com/NixOS/nixpkgs/pull/380691)

I don't particularly care about private/custom plugins, I was just following: 

https://nixos.org/manual/nixpkgs/stable/#adding-new-plugins-to-nixpkgs

And I happened to have `GITHUB_TOKEN` exported, that bugged me for a little while on why I could not run the script to follow the process

I hope this issue can save someone else some research, and if it can help getting it fixed even better

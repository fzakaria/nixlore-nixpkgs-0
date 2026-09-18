From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Pantheon 9 packaging
Date: Fri, 18 Sep 2026 10:46:11 +0000
Message-ID: <554381.c5728903690@nixpkgs.nixlore.dev>
In-Reply-To: <554381@nixpkgs.nixlore.dev>
References: <554381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554381#issuecomment-5728903690
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋 We're currently updating GNOME to version 51 ([#559510](https://github.com/NixOS/nixpkgs/pull/559510)).
> 
> GNOME 51 comes with a new version of glib (2.90.0) that currently appears to break Pantheon via `mutter48` (see https://hydra.nixos.org/build/345931039), which reached EOL with GNOME 48 IIUC. Are there any plans to migrate away from this outdated version of mutter?

Yes I have Mutter 50.4 and GNOME Settings Daemon 50.1 working in the following branch:
https://github.com/amz-x/nixpkgs/tree/nixos-unstable-pantheon

Still need to breakdown commits for each package, and compile a list of packages that needs Pantheon 9 tags, most of them are on unstable revisions.

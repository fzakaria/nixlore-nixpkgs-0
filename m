From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 01 Jun 2026 14:40:40 +0000
Message-ID: <526161.c4593638175@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4593638175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have three modules calling `fusermount` instead of `fusermoun3t`, and one referencing `pkgs.fuse`.

- [x] pam_mount @NetaliDev @chillcicada https://github.com/NixOS/nixpkgs/pull/526741
- [x] lxcfs @NixOS/lxc https://github.com/NixOS/nixpkgs/pull/526739
- [ ] kbfs @Avaq @rvolosatovs @bennofs @kf5grd @np 
- [ ] unionfs-fuse *unmaintained*

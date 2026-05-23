From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl: fix build with gcc 15
Date: Sat, 23 May 2026 19:13:55 +0000
Message-ID: <522833.c4526297587@nixpkgs.nixlore.dev>
In-Reply-To: <522833@nixpkgs.nixlore.dev>
References: <522833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522833#issuecomment-4526297587
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze I'm not opposed to removing this package, I can't find many distros (still) packaging this.
I have found a package on [AUR](https://aur.archlinux.org/packages/owlink-git), [Kali](https://pkg.kali.org/pkg/owl) and Parrot (outdated).
https://repology.org/project/owl/versions
https://repology.org/project/owlink/versions

However, one package, [OpenDrop](https://github.com/seemoo-lab/opendrop) ([at nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opendrop/package.nix)) depends on OWL, according to their README:
> As AirDrop exclusively runs over Apple Wireless Direct Link (AWDL), OpenDrop is only supported on macOS or on Linux systems running an open re-implementation of AWDL such as [OWL](https://github.com/seemoo-lab/owl).

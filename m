From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Thu, 14 Aug 2025 21:29:36 +0000
Message-ID: <433732.c3189922014@nixpkgs.nixlore.dev>
In-Reply-To: <433732@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#issuecomment-3189922014
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec I have resolve all the issues you listed. Also, I have changed the fetchurl, that was in the phosh package, to fetchFromGitlab. fetchurl was here because mason utilizes some meson's wrap subprojects that were present in the tarballs but obviously not in the gitlab repo. So, I have copy this [solution](https://github.com/NixOS/nixpkgs/blob/7b4098152eefac98ed10cce3f0bd75dd1f7266c4/pkgs/tools/audio/yabridge/default.nix#L86-L98) I don't find it pretty, but it works.
> 
> A better solution is to implement these 3 new nix packages:
> 
> * [libcall-ui](https://gitlab.gnome.org/World/Phosh/libcall-ui/)
> * [gvdb](https://gitlab.gnome.org/GNOME/gvdb)
> * [gvc (libgnome-volume-control)](https://gitlab.gnome.org/GNOME/libgnome-volume-control)
> 
> If you want, I can do that in this PR.

@ArmelClo thank you. I think the copied solution is fine and it's fine to have local copies of the required sources. 

@donovanglover over to you.

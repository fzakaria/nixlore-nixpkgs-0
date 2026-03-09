From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.19.0 -> 0.20.1
Date: Mon, 09 Mar 2026 15:46:58 +0000
Message-ID: <497963.c4024754379@nixpkgs.nixlore.dev>
In-Reply-To: <497963@nixpkgs.nixlore.dev>
References: <497963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497963#issuecomment-4024754379
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use --symlink-install in almost all of my projects and having colon with this feature broken for python packages would be problematic for me. I don't use colcon from nixpkgs, so I don't want to block this, but it might be problematic for others too.
> 
> From the link you posted, there seem to be almost no progress in reimplementing this without setuptools. I'd rather help upstream with reimplementing it, but it seems it requires deep knowledge of python packaging, which I don't have.

To use the `--symlink-install` flag, you'll need the `colcon-python-setup-py` package, becuase this flag is especially for python packages. I know `colcon` can make it difficult to understand why something doesn't work. I've built `colcon` for `nixpkgs` because it works independently of ROS. `colcon` has no inherent ROS dependency, so it doesn't need to be in the `nix-ros-overlay`. I think your problems with Colcon from `nixpkgs` will disappear if `colcon-common-extensions` is part of `nixpkgs`, because the Python-specific Colcon plugins are included there. Colcon in `nixpkgs` has come a long way, and for me, the project is not yet complete. I want to see it through to the end because I believe it will be an meaningful enrichment to both `nixpkgs` and ros.

I would also like to take this opportunity to express my sincere gratitude to @Amronos and everyone else who builds `colcon` and ros-specific packages for `nixpkgs`, because it shows me that I am not completely insane in my endeavours.

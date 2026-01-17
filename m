From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: build with OpenShadingLanguage support; openimageio: build with python; openshadinglanguage: improve; openusd: improve
Date: Sat, 17 Jan 2026 09:21:19 +0000
Message-ID: <459786.rc2700804146@nixpkgs.nixlore.dev>
In-Reply-To: <459786.patch.6f1f0a3d5bba@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev> <459786.patch.6f1f0a3d5bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786#discussion_r2700804146
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix

This should probably become `python3Packages.openimageio`, which is a dependency of `python3Packages.openshadinglanguage`? Otherwise, openimageio is compiled twice.

From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ankiAddons.image-occlusion-enhanced: init at version 1.4.0
Date: Mon, 08 Dec 2025 17:55:48 +0000
Message-ID: <468582.c3628308573@nixpkgs.nixlore.dev>
In-Reply-To: <468582@nixpkgs.nixlore.dev>
References: <468582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468582#issuecomment-3628308573
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when I try to build the package with `nix-build -A ankiAddons.image-occlusion-enhanced` from the root of nixpkgs, I'm getting the following error:
> 
> ```
> error: attribute 'image-occlusion-enhanced' in selection path 'ankiAddons.image-occlusion-enhanced' not found
> ```
> 
> Seems like this is cause for concern, so just wanted to know how I could fix this.

You put this in `games/anki/addons/`, but it should be `pkgs/by-name/an/anki/addons/` now.

It also needs to be called in `pkgs/by-name/an/anki/addons/default.nix`. Please keep that file in alphabetical order when you add it.

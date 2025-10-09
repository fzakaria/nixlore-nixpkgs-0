From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:18:18 +0000
Message-ID: <450403.c3387520258@nixpkgs.nixlore.dev>
In-Reply-To: <450403@nixpkgs.nixlore.dev>
References: <450403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450403#issuecomment-3387520258
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > downloaded as a submodule (not sure I can patch the repo AND multiple git submodules via github patch link)
> 
> FYI: Submodules are already resolved in the `src`, and `fetchpatch[2,…]` allow you to rewrite the paths in a patch to be applied into a different subdirectory.
> 
> Example: A patch fetched from upstream Chromium, applied to the vendored copy of Chromium inside Qt WebEngine.
> 
> https://github.com/NixOS/nixpkgs/blob/b7ec54fc70238039a8ea0b0db67e64bb34c87a23/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L164-L169

`extraPrefix` was the missing piece, thanks !

All issues should be resolved I believe, lmk if there's anything I missed

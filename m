From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mplayer
Date: Fri, 14 Nov 2025 09:17:27 +0000
Message-ID: <461499.c3531739885@nixpkgs.nixlore.dev>
In-Reply-To: <461499@nixpkgs.nixlore.dev>
References: <461499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461499#issuecomment-3531739885
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it is an API change in `ffmpeg` and there is an update upstream in MPlayer SVN (we do not use the release anyway).

Thanks, will bump.

> Weirdly, when I run nix build nixpkgs#mplayer, it builds successfully

Well, flakes. My guess is a cached revision from before `staging-next` merge.

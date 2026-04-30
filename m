From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: warp-terminal LICENSE
Date: Thu, 30 Apr 2026 20:17:38 +0000
Message-ID: <515098.c4355864200@nixpkgs.nixlore.dev>
In-Reply-To: <515098@nixpkgs.nixlore.dev>
References: <515098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515098#issuecomment-4355864200
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve For the Metal shaders, you'll unfortunately need to compile them outside the Nix context. Once they’re built, though, they can be used inside Nix

I ran into the same issue while packaging Ghostty in my own nixpkgs-like repo. As a workaround, I'm using this script:
https://github.com/FlameFlag/darwin-packages/blob/master/pkgs/by-name/gh/ghostty/scripts/build-metallib.py

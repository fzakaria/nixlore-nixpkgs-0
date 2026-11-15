From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 16:30:12 +0000
Message-ID: <587727.c6897654901@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#issuecomment-6897654901
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nadim147c I think for some reason some of my multi-line edits aren't coming through. I'll describe some of the edits:

1. `package.nix`: Delete lines 13 - 22 containing freetype, glib, gtk3, libx11, libxcursor, libxext, libxi, libxrandr, libxrender. Also delete lines 50 - 61 from "${jre}/lib/openjdk/lib" till libxrender.
2. `package.nix`: Remove line 89 which contains `mkdir -p "$out/share/doc/morphe-desktop"`

Please make these manually, I think applying github's edits is not working out for this for some reason.

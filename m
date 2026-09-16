From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Wed, 16 Sep 2026 07:00:31 +0000
Message-ID: <541907.c5693375593@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5693375593
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built this branch and tried running it on nixos 26.05 (yes I made sure intel compute runtime was part of graphics.extraPackages).

Since you're on stable, you need to use `pkgs.intel-compute-runtime.drivers` instead.

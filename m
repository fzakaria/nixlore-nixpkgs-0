From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Mon, 01 Dec 2025 18:20:29 +0000
Message-ID: <466390.c3598164995@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3598164995
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also thought about the option to patch CMake. I think the preference for `gmake` is there to choose `gnumake` over other Make implementations on BSD-like systems. I think this also applies for Darwin but I'm not sure. If that is the case then adding the symlink might be the less intrusive option. So that invoking `nix shell nixpkgs#cmake` on Darwin will still lead to the expected result.

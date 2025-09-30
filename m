From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Tue, 30 Sep 2025 03:59:54 +0000
Message-ID: <445298.c3349853857@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3349853857
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i created a fresh new environment with the same flake (and lockfile) and `LD_LIBRARY_PATH` set to just `/run/opengl-driver/lib /run/opengl-driver-32/lib`.

this worked! the dynamic linker was indeed trying to link to an incompatible version of Qt.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdash, tamatool: fixup build after splitting SDL2_ttf.dev
Date: Thu, 02 Jul 2026 09:32:07 +0000
Message-ID: <537744.c4864263289@nixpkgs.nixlore.dev>
In-Reply-To: <537744@nixpkgs.nixlore.dev>
References: <537744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537744#issuecomment-4864263289
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for spotting this, i am too used to pkg-config, meson and cmake just doing the right thing.

https://github.com/NixOS/nixpkgs/blob/b5a7bf2648f5d614c0aabaaa84062691c8846633/pkgs/by-name/sd/sdlpop/package.nix#L43
sdlpop looks like it'd break too, didn't check though.

From: "kosumic" <kosumic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package uv to have uvx alias
Date: Sat, 04 Oct 2025 20:34:53 +0000
Message-ID: <448616.c3368524316@nixpkgs.nixlore.dev>
In-Reply-To: <448616@nixpkgs.nixlore.dev>
References: <448616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448616#issuecomment-3368524316
X-GitHub-Login: kosumic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi `uv` package maintainer here 😄 I'm not quite sure what you're trying to accomplish here. `python3Packages.uv` does not provide the alias because it is not the program, but a (very thin) Python wrapper that happens to contain a symlink to the package, which means changes for `python3Packages.uv` should be done in `pkgs/development/python-modules/uv/default.nix`. Could you elaborate more on your goal? What should your change make possible for users of `python3Packages.uv`?

Oh, I just want to have `uvx` also available with python3Packages.uv. 

Sorry, did not know how this wrapper works.

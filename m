From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Sat, 01 Nov 2025 13:38:39 +0000
Message-ID: <442540.c3476383725@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3476383725
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR relate in any way to the `pyproject-nix` framework by @adisbladis?

No:
All the relevant Nixpkgs APIs remain the same & when `pyproject.nix` is used with those nothing that it touches is changed.
When it's used with `pypyroject.nix`'s own builders (such as in uv2nix) the nixpkgs Python infra is completely ignored.

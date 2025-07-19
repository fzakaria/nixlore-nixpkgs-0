From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pybind11-protobuf: unbreak
Date: Sat, 19 Jul 2025 11:59:07 +0000
Message-ID: <426630.c3092312356@nixpkgs.nixlore.dev>
In-Reply-To: <426630@nixpkgs.nixlore.dev>
References: <426630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426630#issuecomment-3092312356
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix what it should, but what's a bit weird is that I depend on pybind11-protobuf through or-tools, but or-tools already has [fixes](https://github.com/NixOS/nixpkgs/blob/8e7393b58ef287f71065f087b37afa21ddee18f6/pkgs/by-name/or/or-tools/package.nix#L28-L31) that are pretty much for exactly this. @andersk, maybe that needs a bit of touch-up?

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426630`
Commit: `1910563bb3c0a76aae035d578a8c094c5646baa7`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- python312Packages.pybind11-protobuf
- python313Packages.pybind11-protobuf

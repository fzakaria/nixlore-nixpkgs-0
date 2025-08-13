From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 13 Aug 2025 02:16:45 +0000
Message-ID: <433252.c3181961157@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3181961157
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I will take some time to build occtWithVtk and review this PR.
I am a bit confused about the final recipe for OCCT used in build123d.

When setting withVtk = true and enableException = true, occtWithVtk differs from the one defined in
https://github.com/NixOS/nixpkgs/blob/ff42ecd0607f402e0bc0e2e91d5958c3917661db/pkgs/development/python-modules/cadquery-ocp/default.nix#L50-L63
in that it uses a different VTK build with pythonSupport enabled.

From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 02:47:13 +0000
Message-ID: <433252.c3186566532@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3186566532
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add an variant of opencascade-occt built with vtk support in all-packages.nix that can be used by build123d. Maybe occtWithVtk？ not sure if it is good compared with opencascade-occtWithVtk or other form.

I agree! I think I would prefer `opencascade-occtWithVtk` if only for the reason that it'll be grouped with the other `opencascade` packages.

From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 13 Aug 2025 02:27:40 +0000
Message-ID: <433252.c3181976218@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3181976218
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When setting withVtk = true and enableException = true, occtWithVtk differs from the one defined
> in that it uses a different VTK build with pythonSupport enabled.

Hmm, is `occtWithVtk` relative to `vtk-full` or `python3Packages.vtk` somehow? `vtk-full` has `mpiSupport = true`, which might be the difference.

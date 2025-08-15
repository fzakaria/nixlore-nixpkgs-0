From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 04:22:37 +0000
Message-ID: <433252.c3190561469@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3190561469
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, is the plan to use python3Packages.vtk in opencascade-occtWithVtk? Or are we going with vanilla pkgs.vtk in opencascade-occtWithVtk and using python3Packages.vtk in cadquery-ocp, which itself would depend on pkgs.vtk indirectly through opencascade-occtWithVtk? Sorry for the dumb questions, just generally unsure about nixpkgs conventions when it comes to multiple variants of dependencies in the same closure.

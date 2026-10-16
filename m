From: "someonewithpc" <someonewithpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: build with `-fno-ipa-cp-clone` on GCC 16
Date: Fri, 16 Oct 2026 10:14:43 +0000
Message-ID: <574647.c6213250002@nixpkgs.nixlore.dev>
In-Reply-To: <574647@nixpkgs.nixlore.dev>
References: <574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574647#issuecomment-6213250002
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeCAD closed the issue saying they ship OCCT 8, so I'll create another PR to package version 8 and to use it in FreeCAD, but this PR is still needed for other users of OCCT 7.9, like gmsh, netgen and VTK

From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 00:56:49 +0000
Message-ID: <433252.c3190312272@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3190312272
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `build123d` depends on a `vtk` with `pythonSupport`

Yes, cadquery require vtk with pythonSupport and without mpiSupport.
I have opened a pr to switch the configuration of python3Packages.vtk
https://github.com/NixOS/nixpkgs/pull/433853

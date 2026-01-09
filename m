From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: use gdalMinimal instead of gdal
Date: Fri, 09 Jan 2026 16:55:44 +0000
Message-ID: <478275.c3729794178@nixpkgs.nixlore.dev>
In-Reply-To: <478275@nixpkgs.nixlore.dev>
References: <478275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478275#issuecomment-3729794178
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

itk-5.2/itk-5.3/python314Packages.pyvista are known failure on hydra after recent staging-next cycle merged into master with gcc upgrading to gcc15.

python314Packages.pyvista will be built when new pyvista 0.47.0 released.

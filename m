From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Fri, 17 Jul 2026 09:36:01 +0000
Message-ID: <537721.c5001558476@nixpkgs.nixlore.dev>
In-Reply-To: <537721@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#issuecomment-5001558476
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


vtk_9_6 still broken due to namespace collision with openusd, vtk patched the openusd source,
https://gitlab.kitware.com/vtk/vtk/-/blob/master/.gitlab/ci/docker/fedora42/install_openusd.sh#L28-L31

see also openusd discussion
https://github.com/PixarAnimationStudios/OpenUSD/issues/3914

I will open another pr fix this

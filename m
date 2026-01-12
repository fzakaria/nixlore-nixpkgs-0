From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: use gdalMinimal instead of gdal
Date: Mon, 12 Jan 2026 05:22:28 +0000
Message-ID: <478275.c3736933313@nixpkgs.nixlore.dev>
In-Reply-To: <478275@nixpkgs.nixlore.dev>
References: <478275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478275#issuecomment-3736933313
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current Hydra status of package reported as failing in nixpkgs-review:

### PLATFORM: x86_64-linux

| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| ezminc                                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/ezminc.x86_64-linux/all                |
| itk_5_2                                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/itk_5_2.x86_64-linux/all               |
| otb                                                | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/otb.x86_64-linux/all                   |
| python313Packages.pyotb                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pyotb.x86_64-linux/all |
| python313Packages.pyotb.dist                       | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pyotb.dist.x86_64-linux/all |
| python314Packages.dicom2nifti                      | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.dicom2nifti.x86_64-linux/all |
| python314Packages.dicom2nifti.dist                 | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.dicom2nifti.dist.x86_64-linux/all |
| python314Packages.fast-simplification              | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.fast-simplification.x86_64-linux/all |
| python314Packages.fast-simplification.dist         | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.fast-simplification.dist.x86_64-linux/all |
| python314Packages.gstools                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.gstools.x86_64-linux/all |
| python314Packages.gstools.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.gstools.dist.x86_64-linux/all |
| python314Packages.pykrige                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pykrige.x86_64-linux/all |
| python314Packages.pykrige.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pykrige.dist.x86_64-linux/all |
| python314Packages.pymedio                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pymedio.x86_64-linux/all |
| python314Packages.pymedio.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pymedio.dist.x86_64-linux/all |
| python314Packages.pyotb                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pyotb.x86_64-linux/all |
| python314Packages.pyotb.dist                       | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pyotb.dist.x86_64-linux/all |
| python314Packages.pyvista                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pyvista.x86_64-linux/all |
| python314Packages.pyvista.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.pyvista.dist.x86_64-linux/all |
| python314Packages.torchio                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.torchio.x86_64-linux/all |
| python314Packages.torchio.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.torchio.dist.x86_64-linux/all |

Looks like no new breakages are introduced by this PR.

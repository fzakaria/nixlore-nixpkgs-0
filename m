From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geos: 3.13.1 -> 3.14.0
Date: Mon, 29 Sep 2025 08:40:15 +0000
Message-ID: <445802.c3345713147@nixpkgs.nixlore.dev>
In-Reply-To: <445802@nixpkgs.nixlore.dev>
References: <445802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445802#issuecomment-3345713147
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results on master, all those packages are already broken there:



| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| python312Packages.ax-platform                      | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.ax-platform.x86_64-linux/all |
| python312Packages.geoarrow-pandas                  | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.geoarrow-pandas.x86_64-linux/all |
| python312Packages.geoarrow-pyarrow                 | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.geoarrow-pyarrow.x86_64-linux/all |
| python312Packages.sasmodels                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.sasmodels.x86_64-linux/all |
| python312Packages.visions                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.visions.x86_64-linux/all |
| python312Packages.ydata-profiling                  | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.ydata-profiling.x86_64-linux/all |
| python313Packages.ax-platform                      | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.ax-platform.x86_64-linux/all |
| python313Packages.geoarrow-pandas                  | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.geoarrow-pandas.x86_64-linux/all |
| python313Packages.geoarrow-pyarrow                 | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.geoarrow-pyarrow.x86_64-linux/all |
| python313Packages.sasmodels                        | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.sasmodels.x86_64-linux/all |
| python313Packages.visions                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.visions.x86_64-linux/all |
| python313Packages.ydata-profiling                  | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.ydata-profiling.x86_64-linux/all |

@NixOS/geospatial I think this is ready for a review, thanks!

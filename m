From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xyzservices: 2026.3.0 -> 2026.9.1
Date: Mon, 19 Oct 2026 08:18:18 +0000
Message-ID: <574082.c6262828559@nixpkgs.nixlore.dev>
In-Reply-To: <574082@nixpkgs.nixlore.dev>
References: <574082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574082#issuecomment-6262828559
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every single one of these failing packages also fail on linux:

| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| alpaca                                             | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/alpaca.x86_64-linux/all                |
| multiqc                                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/multiqc.x86_64-linux/all               |
| convertx                                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/convertx.x86_64-linux/all              |
| napari                                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/napari.x86_64-linux/all                |
| newelle                                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/newelle.x86_64-linux/all               |
| ome_zarr                                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/ome_zarr.x86_64-linux/all              |
| libretranslate                                     | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/libretranslate.x86_64-linux/all        |
| mobsf                                              | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/mobsf.x86_64-linux/all                 |
| python313Packages.async-geotiff                    | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.async-geotiff.x86_64-linux/all |
| python313Packages.bsuite                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.bsuite.x86_64-linux/all |
| python313Packages.bumps                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.bumps.x86_64-linux/all |
| python313Packages.cyclebane                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.cyclebane.x86_64-linux/all |
| python313Packages.datashader                       | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.datashader.x86_64-linux/all |
| python313Packages.holoviews                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.holoviews.x86_64-linux/all |
| python313Packages.hvplot                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.hvplot.x86_64-linux/all |
| python313Packages.intake                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.intake.x86_64-linux/all |
| python313Packages.iplotx                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.iplotx.x86_64-linux/all |
| python313Packages.linearmodels                     | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.linearmodels.x86_64-linux/all |
| python313Packages.libretranslate                   | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.libretranslate.x86_64-linux/all |
| python313Packages.msticpy                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.msticpy.x86_64-linux/all |
| python313Packages.nbsmoke                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.nbsmoke.x86_64-linux/all |
| python313Packages.mjviser                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.mjviser.x86_64-linux/all |
| python313Packages.niaarm                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.niaarm.x86_64-linux/all |
| python313Packages.ome-zarr                         | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.ome-zarr.x86_64-linux/all |
| python313Packages.ome-zarr-models                  | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.ome-zarr-models.x86_64-linux/all |
| python313Packages.osmnx                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.osmnx.x86_64-linux/all |
| python313Packages.panel                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.panel.x86_64-linux/all |
| python313Packages.napari                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.napari.x86_64-linux/all |
| python313Packages.plopp                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.plopp.x86_64-linux/all |
| python313Packages.qcodes                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.qcodes.x86_64-linux/all |
| python313Packages.qcodes-contrib-drivers           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.qcodes-contrib-drivers.x86_64-linux/all |
| python313Packages.rio-tiler                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.rio-tiler.x86_64-linux/all |
| python313Packages.sasmodels                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.sasmodels.x86_64-linux/all |
| python313Packages.scipp                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.scipp.x86_64-linux/all |
| python313Packages.sciline                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.sciline.x86_64-linux/all |
| python313Packages.scippnexus                       | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.scippnexus.x86_64-linux/all |
| python313Packages.scippneutron                     | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.scippneutron.x86_64-linux/all |
| python313Packages.reflex                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.reflex.x86_64-linux/all |
| python313Packages.skrl                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.skrl.x86_64-linux/all |
| python313Packages.textnets                         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.textnets.x86_64-linux/all |
| python313Packages.textacy                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.textacy.x86_64-linux/all |
| python313Packages.viser                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.viser.x86_64-linux/all |
| python313Packages.shimmy                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.shimmy.x86_64-linux/all |
| python314Packages.async-geotiff                    | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.async-geotiff.x86_64-linux/all |
| python314Packages.bumps                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.bumps.x86_64-linux/all |
| python314Packages.bsuite                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.bsuite.x86_64-linux/all |
| python314Packages.cyclebane                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.cyclebane.x86_64-linux/all |
| python314Packages.datashader                       | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.datashader.x86_64-linux/all |
| python313Packages.vmas                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.vmas.x86_64-linux/all |
| python314Packages.holoviews                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.holoviews.x86_64-linux/all |
| python314Packages.hvplot                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.hvplot.x86_64-linux/all |
| python314Packages.intake                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.intake.x86_64-linux/all |
| python314Packages.iplotx                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.iplotx.x86_64-linux/all |
| python314Packages.linearmodels                     | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.linearmodels.x86_64-linux/all |
| python314Packages.libretranslate                   | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.libretranslate.x86_64-linux/all |
| python314Packages.msticpy                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.msticpy.x86_64-linux/all |
| python314Packages.nbsmoke                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.nbsmoke.x86_64-linux/all |
| python314Packages.mjviser                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.mjviser.x86_64-linux/all |
| python314Packages.niaarm                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.niaarm.x86_64-linux/all |
| python314Packages.ome-zarr                         | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.ome-zarr.x86_64-linux/all |
| python314Packages.ome-zarr-models                  | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.ome-zarr-models.x86_64-linux/all |
| python314Packages.osmnx                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.osmnx.x86_64-linux/all |
| python314Packages.napari                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.napari.x86_64-linux/all |
| python314Packages.panel                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.panel.x86_64-linux/all |
| python314Packages.plopp                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.plopp.x86_64-linux/all |
| python314Packages.qcodes                           | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.qcodes.x86_64-linux/all |
| python314Packages.qcodes-contrib-drivers           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.qcodes-contrib-drivers.x86_64-linux/all |
| python314Packages.rio-tiler                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.rio-tiler.x86_64-linux/all |
| python314Packages.sciline                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.sciline.x86_64-linux/all |
| python314Packages.scipp                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.scipp.x86_64-linux/all |
| python314Packages.sasmodels                        | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.sasmodels.x86_64-linux/all |
| python314Packages.scippnexus                       | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.scippnexus.x86_64-linux/all |
| python314Packages.scippneutron                     | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.scippneutron.x86_64-linux/all |
| python314Packages.reflex                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.reflex.x86_64-linux/all |
| python314Packages.shimmy                           | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.shimmy.x86_64-linux/all |
| python314Packages.textnets                         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.textnets.x86_64-linux/all |
| python314Packages.viser                            | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.viser.x86_64-linux/all |
| python314Packages.textacy                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.textacy.x86_64-linux/all |
| tocpdf                                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/tocpdf.x86_64-linux/all                |
| python314Packages.vmas                             | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python314Packages.vmas.x86_64-linux/all |
| sasview                                            | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/sasview.x86_64-linux/all               |

So I think this is ready.

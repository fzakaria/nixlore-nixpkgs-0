From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: expand pythonPath bash array for structuredAttrs for wrapPythonProgramsIn
Date: Sat, 24 Jan 2026 09:38:56 +0000
Message-ID: <483072.c3794315614@nixpkgs.nixlore.dev>
In-Reply-To: <483072@nixpkgs.nixlore.dev>
References: <483072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483072#issuecomment-3794315614
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483072`
Commit: `cddf8386d894b8bfefe7afce027fe9a0f51000d1`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :x: 34 packages failed to build:

- cgit-pink
- cgit-pink.debug
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- supercell-wx
- umap
- umap.dist
- xfstests

  :white_check_mark: 477 packages built:

- alfred
- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- appvm
- arubaotp-seed-extractor
- bada-bib
- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- better-control
- blueberry
- blueman
- botamusique
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- c3d
- cambalache
- carla
- cartridges
- cgit
- cgit.debug
- cloudcompare
- collectd
- csxcad
- deja-dup
- diffoscope
- diffoscope.dist
- diffoscope.man
- direwolf-unstable
- docker-machine-kvm2
- dupeguru
- duplicity
- duplicity.dist
- duply
- easycrypt
- ebpf-usb
- elastix
- elmerfem
- entwine
- exhibit
- ezminc
- f3d
- f3d.man
- fast-downward
- fdroidserver
- fdroidserver.dist
- field-monitor
- fio
- foxtrotgps
- freecad
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gdal (python313Packages.gdal)
- gdalMinimal
- gdcm
- gmt
- gnome-boxes
- gnome-tweaks
- gplates
- gpredict
- gpredict-unstable
- gpsd
- grass
- hamster
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- howdy
- indi-3rdparty.indi-gpsd
- indi-full
- indi-full-nonfree
- ingen
- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- itk (itk_5)
- itk_5_2
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.koi
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.marble
- kdePackages.marble.debug
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- kdiskmark
- kgeotag
- koboldcpp
- kraft
- kstars
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linux-enable-ir-emitter
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- lmms
- lxqt.obconf-qt
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- mepo
- merkaartor
- mgmt
- minikube
- mininet
- mininet.py (python313Packages.mininet-python, python313Packages.mininet-python.py)
- mirtk
- mrtrix
- mysql-workbench
- neard
- neard.dev
- nordic
- nordic.sddm
- obconf
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- octavePackages.dicom
- octavePackages.mapping
- open-fprintd
- open-fprintd.dist
- openbox
- openems
- openorienteering-mapper
- osmscout-server
- otb
- paraview
- parmmg
- parmmg.dev
- patchance
- pcl
- pdal
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- perlPackages.Tirex (perl5Packages.Tirex)
- perlPackages.Tirex.devdoc (perl5Packages.Tirex.devdoc)
- pince
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- podman-bootc
- pokete
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- postgresql18Packages.postgis
- postgresql18Packages.postgis.doc
- prometheus-libvirt-exporter
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.itk
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.bcc
- python314Packages.bcc.man
- python314Packages.cartopy
- python314Packages.cartopy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.django-bootstrap4
- python314Packages.django-bootstrap4.dist
- python314Packages.django-bootstrap5
- python314Packages.django-bootstrap5.dist
- python314Packages.drf-extra-fields
- python314Packages.drf-extra-fields.dist
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.fiona
- python314Packages.fiona.dist
- python314Packages.firedrake
- python314Packages.firedrake.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.gdal
- python314Packages.gdcm
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.itk
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.mayavi
- python314Packages.mayavi.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.mininet-python (python314Packages.mininet-python.py)
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.morecantile
- python314Packages.morecantile.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.netbox-documents
- python314Packages.netbox-documents.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.pandera
- python314Packages.pandera.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyogrio
- python314Packages.pyogrio.dist
- python314Packages.pyotb
- python314Packages.pyotb.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist
- python314Packages.rasterio
- python314Packages.rasterio.dist
- python314Packages.rio-stac
- python314Packages.rio-stac.dist
- python314Packages.rioxarray
- python314Packages.rioxarray.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.vtk
- python314Packages.wktutils
- python314Packages.wktutils.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- pytrainer
- pytrainer.dist
- qcsxcad
- qcsxcad.dev
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qgis
- qgis-ltr
- qgis.man
- qmapshack
- raysession
- rtabmap
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- saga
- selinux-sandbox
- simpleitk
- sockdump
- sumo
- sumorobot-manager
- survex
- system76-scheduler
- tautulli
- therion
- tuhi
- tunnelx
- udig
- utterly-nord-plasma
- vagrant
- valhalla
- viking
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- waybar
- wike
- xen-guest-agent
- xfce4-dockbarx-plugin
- xtf
- xtf.dev
- xtf.doc
- zrythm

---

Error logs: `x86_64-linux`

cgit-pink
<pre>/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/stddef.h:468:9: note: macro &#x27;unreachable&#x27; defined here
  468 | #define unreachable() (__builtin_unreachable ())
      |         ^~~~~~~~~~~
reflog.c:263:29: error: &#x27;unreachable&#x27; undeclared (first use in this function); did you mean &#x27;mark_reachable&#x27;?
  263 |                         if (unreachable(cb, old_commit, ooid) || unreachable(cb, new_commit, noid))
      |                             ^~~~~~~~~~~
      |                             mark_reachable
reflog.c:263:29: note: each undeclared identifier is reported only once for each function it appears in
reflog.c:263:98: error: macro &#x27;unreachable&#x27; passed 3 arguments, but takes just 0
  263 |                         if (unreachable(cb, old_commit, ooid) || unreachable(cb, new_commit, noid))
      |                                                                                                  ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/stddef.h:468:9: note: macro &#x27;unreachable&#x27; defined here
  468 | #define unreachable() (__builtin_unreachable ())
      |         ^~~~~~~~~~~
cc -o refs.o -c -MF ./.depend/refs.o.d -MQ refs.o -MMD -MP    -g -O2 -Wall -I. -DHAVE_SYSINFO -DGIT_HOST_CPU=&quot;\&quot;x86_64\&quot;&quot; -DHAVE_ALLOCA_H -DNO_CURL -DSUPPORTS_SIMPLE_IPC -DSHA1_DC -DSHA1DC_NO_STANDARD_INCLUDES -DSHA1DC_INIT_SAFE_HASH_DEFAULT=0 -DSHA1DC_CUSTOM_INCLUDE_SHA1_C=&quot;\&quot;cache.h\&quot;&quot; -DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=&quot;\&quot;git-compat-util.h\&quot;&quot; -DSHA256_BLK  -DHAVE_PATHS_H -DHAVE_DEV_TTY -DHAVE_CLOCK_GETTIME -DHAVE_CLOCK_MONOTONIC -DHAVE_SYNC_FILE_RANGE -DHAVE_GETDELIM &#x27;-DPROCFS_EXECUTABLE_PATH=&quot;/proc/self/exe&quot;&#x27; -DFREAD_READS_DIRECTORIES -DNO_STRLCPY -DSHELL_PATH=&#x27;&quot;/bin/sh&quot;&#x27;  refs.c
cc -o refs/debug.o -c -MF refs/.depend/debug.o.d -MQ refs/debug.o -MMD -MP    -g -O2 -Wall -I. -DHAVE_SYSINFO -DGIT_HOST_CPU=&quot;\&quot;x86_64\&quot;&quot; -DHAVE_ALLOCA_H -DNO_CURL -DSUPPORTS_SIMPLE_IPC -DSHA1_DC -DSHA1DC_NO_STANDARD_INCLUDES -DSHA1DC_INIT_SAFE_HASH_DEFAULT=0 -DSHA1DC_CUSTOM_INCLUDE_SHA1_C=&quot;\&quot;cache.h\&quot;&quot; -DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=&quot;\&quot;git-compat-util.h\&quot;&quot; -DSHA256_BLK  -DHAVE_PATHS_H -DHAVE_DEV_TTY -DHAVE_CLOCK_GETTIME -DHAVE_CLOCK_MONOTONIC -DHAVE_SYNC_FILE_RANGE -DHAVE_GETDELIM &#x27;-DPROCFS_EXECUTABLE_PATH=&quot;/proc/self/exe&quot;&#x27; -DFREAD_READS_DIRECTORIES -DNO_STRLCPY -DSHELL_PATH=&#x27;&quot;/bin/sh&quot;&#x27;  refs/debug.c
cc -o refs/files-backend.o -c -MF refs/.depend/files-backend.o.d -MQ refs/files-backend.o -MMD -MP    -g -O2 -Wall -I. -DHAVE_SYSINFO -DGIT_HOST_CPU=&quot;\&quot;x86_64\&quot;&quot; -DHAVE_ALLOCA_H -DNO_CURL -DSUPPORTS_SIMPLE_IPC -DSHA1_DC -DSHA1DC_NO_STANDARD_INCLUDES -DSHA1DC_INIT_SAFE_HASH_DEFAULT=0 -DSHA1DC_CUSTOM_INCLUDE_SHA1_C=&quot;\&quot;cache.h\&quot;&quot; -DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=&quot;\&quot;git-compat-util.h\&quot;&quot; -DSHA256_BLK  -DHAVE_PATHS_H -DHAVE_DEV_TTY -DHAVE_CLOCK_GETTIME -DHAVE_CLOCK_MONOTONIC -DHAVE_SYNC_FILE_RANGE -DHAVE_GETDELIM &#x27;-DPROCFS_EXECUTABLE_PATH=&quot;/proc/self/exe&quot;&#x27; -DFREAD_READS_DIRECTORIES -DNO_STRLCPY -DSHELL_PATH=&#x27;&quot;/bin/sh&quot;&#x27;  refs/files-backend.c
make[1]: *** [Makefile:2569: reflog.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:76: cgit] Error 2</pre>

python313Packages.odc-geo
<pre>E        +    where &lt;Geographic 2D CRS: EPSG:4326&gt;\nName: WGS 84\nAxis Info [ellipsoidal]:\n- Lat[north]: Geodetic latitude (degree)\n- Lon[ea...-180.0, -90.0, 180.0, 90.0)\nDatum: World Geodetic System 1984 ensemble\n- Ellipsoid: WGS 84\n- Prime Meridian: Greenwich\n = CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;).proj
E        +      where CRS(&#x27;GEOGCRS[&quot;WGS 84&quot;,ENSEMBLE[&quot;World Geodetic System 1984 ensemble&quot;,MEMBER[&quot;World Geodetic System 1984 (Transit)&quot;],ME...2925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;) = GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)).crs
E        +        where GeoBox((8, 11), Affine(566047.0585719852, 0.0, -1698141.1757159554,\n       0.0, -566047.0585719852, 2264188.234287941)...925199433]],USAGE[SCOPE[&quot;Horizontal component of 3D system.&quot;],AREA[&quot;World.&quot;],BBOX[-90,-180,90,180]],ID[&quot;EPSG&quot;,4326]]&#x27;)) = &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff686f7a70&gt;.geobox
E        +          where &lt;odc.geo._xr_interop.ODCExtensionDs object at 0x7fff686f7a70&gt; = &lt;xarray.Dataset&gt; Size: 540B\nDimensions:      (time: 1, y: 8, x: 11, dim_0: 3)\nCoordinates:\n  * time         (time) dat...     (time, y, x) uint16 176B dask.array&lt;chunksize=(1, 4, 4), meta=np.ndarray&gt;\n    c            (dim_0) int64 24B 2 3 4.odc

tests/test_xr_interop.py:499: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /build/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_xr_interop.py::test_xr_reproject[None-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[None-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-xx_time1] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None] - assert None is not None
FAILED tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-xx_time1] - assert None is not None
= 6 failed, 667 passed, 11 skipped, 79 deselected, 1 xfailed, 1 warning in 10.70s =</pre>

supercell-wx
<pre>                 from /build/source/external/maplibre-native/src/mbgl/style/layers/symbol_layer_properties.hpp:9,
                 from /build/source/external/maplibre-native/src/mbgl/text/quads.hpp:4,
                 from /build/source/external/maplibre-native/src/mbgl/layout/symbol_instance.hpp:3,
                 from /build/source/external/maplibre-native/src/mbgl/renderer/buckets/symbol_bucket.hpp:6,
                 from /build/source/external/maplibre-native/src/mbgl/renderer/buckets/symbol_bucket.cpp:2:
/build/source/external/maplibre-native/include/mbgl/style/property_expression.hpp: In member function &#x27;bool mbgl::SymbolBucket::hasVariableTextAnchors() const&#x27;:
/build/source/external/maplibre-native/include/mbgl/style/property_expression.hpp:80:7: note: declared here
   80 | class PropertyExpression final : public PropertyExpressionBase {
      |       ^~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
[118/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_background_layer.cpp.o
[119/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_heatmap_layer.cpp.o
[120/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_fill_layer.cpp.o
[121/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_circle_layer.cpp.o
[122/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_hillshade_layer.cpp.o
[123/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/programs/programs.cpp.o
[124/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_fill_extrusion_layer.cpp.o
[125/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_line_layer.cpp.o
[126/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/renderer/layers/render_raster_layer.cpp.o
ninja: build stopped: subcommand failed.</pre>

xfstests
<pre>   76 | datapidchk(pid, buffer, bsize, offset, errmsg)
      | ^~~~~~~~~~
forker.c: In function &#x27;background&#x27;:
forker.c:108:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  108 | background(prefix)
      | ^~~~~~~~~~
forker.c: In function &#x27;forker&#x27;:
forker.c:134:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  134 | forker(ncopies, mode, prefix)
      | ^~~~~~
file_lock.c: In function &#x27;file_lock&#x27;:
file_lock.c:37:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
   37 | file_lock(fd, flags, errormsg)
      | ^~~~~~~~~
file_lock.c: In function &#x27;record_lock&#x27;:
file_lock.c:112:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  112 | record_lock(fd, flags, start, len, errormsg)
      | ^~~~~~~~~~~
make[1]: *** [include/buildrules:30: lib] Error 2
make: *** [Makefile:51: default] Error 2</pre>

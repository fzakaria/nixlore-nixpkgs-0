From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 10:54:35 +0000
Message-ID: <496163.c3990219121@nixpkgs.nixlore.dev>
In-Reply-To: <496163@nixpkgs.nixlore.dev>
References: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163#issuecomment-3990219121
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
Mär 03 11:50:25 Yon systemd[3481]: Starting KDE Plasma Workspace...
Mär 03 11:50:25 Yon plasmashell[4333]: Initializing high-DPI scaling
Mär 03 11:50:25 Yon plasmashell[4333]: environment variable set: QT_SCREEN_SCALE_FACTORS ""
Mär 03 11:50:25 Yon plasmashell[4333]: Initialization done, high-DPI scaling is active
Mär 03 11:50:25 Yon plasmashell[4333]: init_platform called with pluginNamesWithArguments "xcb" platformPluginPath "" platformThemeName ""
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/2a14qagiixsr4f539wi82fr5v5z8biq8-qtvirtualkeyboard-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/wfa4826yrm7jb7v1bnpb6kwhmydbs0j0-plasma5support-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/7y41ss7zdzplxszgsr6hv5zdh38lm5f0-milou-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/2lwnkhmab609d1qkg6hq7k5frzr0d844-libksysguard-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/7jnqd4dw84h6msi52i9hnzlx6kngyz0p-kwin-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/sxdh8v31v6hyhhcsq1zxn21w8k9gaf57-breeze-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/bv5swcgyc41klc8al0k76s8f8wwbxz8f-frameworkintegration-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/7jx96w6c8phqxqf7dfivj5ciyxnrsa2x-aurorae-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/4ys8aqrg061hyzy5685dz4pk6afih70l-ktexteditor-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/an014ayfg6dri9a91rl18gc89x6ijd38-kscreenlocker-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/s2llc5y2wwzbcrwr70056rc9m6q1kva8-libkscreen-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/mq3yv5rlcgccsc2f63sbgkbsr6xzwpfk-layer-shell-qt-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/lh5cfw0sj375i9pn4z8dc64drgpmrnbh-qtmultimedia-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/a50cndm8hgdb5xsqb5dm3gfq5rq0xwmc-qtquick3d-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/y9f7zypzp2an6ddwc5ngf944zzjqc85k-kio-extras-25.12.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/jk9vwfnmmmwh1xgaj34qpif57nch5vys-kglobalacceld-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/6gr8wf9lhdj01793b03d7xf0rvqgbyj9-kactivitymanagerd-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/0pkr6ng8nk6lb2gnygh8xr1k1l2f1r9j-kauth-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/3zzz5ifxxk9pb9wgw8gf8d2ampkh19cb-baloo-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/zvlsfvbpd1wnyzcxsx9snps3jgxa2k5c-kio-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/w0pyh9jxnjvicwgjvh7i2w0xyz3zq2gd-kwindowsystem-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/zg9r883inl53872cwz2yc4kjwrv4jgad-kidletime-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/bx58qf6570l48cb53k1g4g0k2s858b7y-kfilemetadata-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/80lpz69ck0p8b2wxrsc6619hnnzfdvj7-qqc2-breeze-style-6.6.1/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/ii9615sygyx8iipypf3sar077i0yq0bh-qqc2-desktop-style-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/7xvda44khi2xz7c7nhs42l87f2g2hlfm-sonnet-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/8wfd7xll7046lvyms05m98c7vz1di5s2-kiconthemes-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/i9x2brfz1xqmgm44xzdqpnhpl9a7s1qb-ki18n-6.23.0/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/6024n0y9zj6jy311ap01gisz04i3qkgn-qtwayland-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/85q9lcqc3mhdnyqhhsifbyk44n5vp8am-qtlocation-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/avx6lg3qrzr67z1d45xmiz065dq1rkcl-qtpositioning-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/4z51xyah9h8h3al1wclvgy6cb04vq0vl-qtdeclarative-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/f7v1w9ydnhhiggyiim63rcwc2lswafbw-qtsvg-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqlinuxfb.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqlinuxfb.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "linuxfb"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QLinuxFbIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("linuxfb")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqminimalegl.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqminimalegl.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "minimalegl"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QMinimalEglIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("minimalegl")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqxcb.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqxcb.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "xcb"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QXcbIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("xcb")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqvnc.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqvnc.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "vnc"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QVncIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("vnc")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqvkkhrdisplay.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqvkkhrdisplay.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "vkkhrdisplay"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QVkKhrDisplayIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("vkkhrdisplay")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqminimal.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqminimal.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "minimal"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QMinimalIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("minimal")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqwayland.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqwayland.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "wayland",
                                                    "wayland-egl",
                                                    "wayland-brcm"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QWaylandIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("wayland", "wayland-egl", "wayland-brcm")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqeglfs.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqeglfs.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "eglfs"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QEglFSIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("eglfs")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqoffscreen.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Found metadata in lib /nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqoffscreen.so, metadata=
                                        {
                                            "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
                                            "MetaData": {
                                                "Keys": [
                                                    "offscreen"
                                                ]
                                            },
                                            "archlevel": 1,
                                            "className": "QOffscreenIntegrationPlugin",
                                            "debug": false,
                                            "version": 395776
                                        }
                                        
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("offscreen")
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/6x1j42zq1gl6rc9rs019hyfkyxfc2i90-nextcloud-client-4.0.6/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/30pd88d0mjb1b0kgsh0fa2xng9gjwp4x-system-path/lib/qt-5.15.18/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/30pd88d0mjb1b0kgsh0fa2xng9gjwp4x-system-path/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqlinuxfb.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("linuxfb")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqminimalegl.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("minimalegl")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqxcb.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("xcb")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqvnc.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("vnc")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqvkkhrdisplay.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("vkkhrdisplay")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqminimal.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("minimal")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqwayland.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("wayland", "wayland-egl", "wayland-brcm")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqeglfs.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("eglfs")
Mär 03 11:50:25 Yon plasmashell[4333]: looking at "libqoffscreen.so"
Mär 03 11:50:25 Yon plasmashell[4333]: Got keys from plugin meta data QList("offscreen")
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/lib/qt-6/plugins/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: checking directory path "/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/platforms" ...
Mär 03 11:50:25 Yon plasmashell[4333]: Attempting to load Qt platform plugin "xcb" with arguments QList()
Mär 03 11:50:25 Yon plasmashell[4333]: "/nix/store/w4q31b93w262q2b75ri3jc7m3xd4i31h-qtbase-6.10.2/lib/qt-6/plugins/platforms/libqxcb.so" loaded library
Mär 03 11:50:25 Yon plasmashell[4333]: could not connect to display 
Mär 03 11:50:25 Yon plasmashell[4333]: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
Mär 03 11:50:25 Yon plasmashell[4333]: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Mär 03 11:50:25 Yon plasmashell[4333]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
                                        
                                        Available platform plugins are: linuxfb, minimalegl, xcb, vnc, vkkhrdisplay, minimal, wayland-brcm, wayland-egl, wayland, eglfs, offscreen.
Mär 03 11:50:25 Yon systemd-coredump[4348]: Process 4333 (.plasmashell-wr) of user 1000 dumped core.
                                             
                                             Module libICE.so.6 without build-id.
                                             Module libSM.so.6 without build-id.
                                             Module libX11-xcb.so.1 without build-id.
                                             Module libxcb-xkb.so.1 without build-id.
                                             Module libxcb-shape.so.0 without build-id.
                                             Module libxcb-render.so.0 without build-id.
                                             Module libxcb-xfixes.so.0 without build-id.
                                             Module libxcb-sync.so.1 without build-id.
                                             Module libxcb-shm.so.0 without build-id.
                                             Module libxcb-render-util.so.0 without build-id.
                                             Module libxcb-image.so.0 without build-id.
                                             Module libxcb-util.so.1 without build-id.
                                             Module libxcb-icccm.so.4 without build-id.
                                             Module libxcb-cursor.so.0 without build-id.
                                             Module libxkbcommon-x11.so.0 without build-id.
                                             Module libunistring.so.5 without build-id.
                                             Module libselinux.so.1 without build-id.
                                             Module libpsl.so.5 without build-id.
                                             Module libssh2.so.1 without build-id.
                                             Module libidn2.so.0 without build-id.
                                             Module libnghttp2.so.14 without build-id.
                                             Module libngtcp2.so.16 without build-id.
                                             Module libngtcp2_crypto_ossl.so.0 without build-id.
                                             Module libnghttp3.so.9 without build-id.
                                             Module libduktape.so.207 without build-id.
                                             Module libogg.so.0 without build-id.
                                             Module libvorbis.so.0 without build-id.
                                             Module libgraphite2.so.3 without build-id.
                                             Module libexpat.so.1 without build-id.
                                             Module libpcre2-8.so.0 without build-id.
                                             Module libpxbackend-1.0.so without build-id.
                                             Module libbrotlicommon.so.1 without build-id.
                                             Module libkeyutils.so.1 without build-id.
                                             Module libkrb5support.so.0 without build-id.
                                             Module libcom_err.so.3 without build-id.
                                             Module libk5crypto.so.3 without build-id.
                                             Module libkrb5.so.3 without build-id.
                                             Module libltdl.so.7 without build-id.
                                             Module libvorbisfile.so.3 without build-id.
                                             Module liblzma.so.5 without build-id.
                                             Module libbz2.so.1 without build-id.
                                             Module libimobiledevice-glue-1.0.so.0 without build-id.
                                             Module libusbmuxd-2.0.so.7 without build-id.
                                             Module libGLdispatch.so.0 without build-id.
                                             Module libpcre2-16.so.0 without build-id.
                                             Module libb2.so.1 without build-id.
                                             Module libdouble-conversion.so.3 without build-id.
                                             Module libicudata.so.76 without build-id.
                                             Module libicuuc.so.76 without build-id.
                                             Module libicui18n.so.76 without build-id.
                                             Module libfreetype.so.6 without build-id.
                                             Module libmd4c.so.0 without build-id.
                                             Module libharfbuzz.so.0 without build-id.
                                             Module libpng16.so.16 without build-id.
                                             Module libfontconfig.so.1 without build-id.
                                             Module libEGL.so.1 without build-id.
                                             Module libvulkan.so without build-id.
                                             Module libproxy.so.1 without build-id.
                                             Module libz.so.1 without build-id.
                                             Module libzstd.so.1 without build-id.
                                             Module libbrotlidec.so.1 without build-id.
                                             Module libgssapi_krb5.so.2 without build-id.
                                             Module libgomp.so.1 without build-id.
                                             Module libxcb-keysyms.so.1 without build-id.
                                             Module libXfixes.so.3 without build-id.
                                             Module libxcb-res.so.0 without build-id.
                                             Module libcanberra.so.0 without build-id.
                                             Module libplist-2.0.so.4 without build-id.
                                             Module libimobiledevice-1.0.so.6 without build-id.
                                             Module libattr.so.1 without build-id.
                                             Module libacl.so.1 without build-id.
                                             Module libXdmcp.so.6 without build-id.
                                             Module libffi.so.8 without build-id.
                                             Module libXau.so.6 without build-id.
                                             Module libXext.so.6 without build-id.
                                             Module libgcc_s.so.1 without build-id.
                                             Module libstdc++.so.6 without build-id.
                                             Module libOpenGL.so.0 without build-id.
                                             Module libGLX.so.0 without build-id.
                                             Module libxkbcommon.so.0 without build-id.
                                             Module libX11.so.6 without build-id.
                                             Module libxcb-randr.so.0 without build-id.
                                             Module libxcb.so.1 without build-id.
                                             Stack trace of thread 4333:
                                             #0  0x00007f5987a9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                             #1  0x00007f5987a4265e raise (libc.so.6 + 0x4265e)
                                             #2  0x00007f5987a29350 abort (libc.so.6 + 0x29350)
                                             #3  0x00007f59882d7342 _Z6qAbortv (libQt6Core.so.6 + 0xd7342)
                                             #4  0x00007f598832ff81 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x12ff81)
                                             #5  0x00007f59882d8bd2 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xd8bd2)
                                             #6  0x00007f5988b48877 _ZL13init_platformRK7QStringS1_S1_RiPPc.cold (libQt6Gui.so.6 + 0x148877)
                                             #7  0x00007f5988c03a82 _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt6Gui.so.6 + 0x203a82)
                                             #8  0x00007f5988c046e0 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt6Gui.so.6 + 0x2046e0)
                                             #9  0x00007f59883c787d _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x1c787d)
                                             #10 0x00007f5988c092dd _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x2092dd)
                                             #11 0x00007f598b1ad5b5 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x1ad5b5)
                                             #12 0x0000565546b1f7ce main (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x357ce)
                                             #13 0x00007f5987a2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                             #14 0x00007f5987a2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                             #15 0x0000565546b203e5 _start (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x363e5)
                                             ELF object binary architecture: AMD x86-64
Mär 03 11:50:25 Yon systemd[3481]: plasma-plasmashell.service: Main process exited, code=dumped, status=6/ABRT
Mär 03 11:50:25 Yon systemd[3481]: plasma-plasmashell.service: Failed with result 'core-dump'.
Mär 03 11:50:25 Yon systemd[3481]: Failed to start KDE Plasma Workspace.
Mär 03 11:50:25 Yon systemd[3481]: plasma-plasmashell.service: Scheduled restart job, restart counter is at 1.
Mär 03 11:50:25 Yon systemd[3481]: Starting KDE Plasma Workspace...
Mär 03 11:50:26 Yon systemd-coredump[4397]: Process 4390 (.plasmashell-wr) of user 1000 dumped core.
                                             
                                             Module libICE.so.6 without build-id.
                                             Module libSM.so.6 without build-id.
                                             Module libX11-xcb.so.1 without build-id.
                                             Module libxcb-xkb.so.1 without build-id.
                                             Module libxcb-shape.so.0 without build-id.
                                             Module libxcb-render.so.0 without build-id.
                                             Module libxcb-xfixes.so.0 without build-id.
                                             Module libxcb-sync.so.1 without build-id.
                                             Module libxcb-shm.so.0 without build-id.
                                             Module libxcb-render-util.so.0 without build-id.
                                             Module libxcb-image.so.0 without build-id.
                                             Module libxcb-util.so.1 without build-id.
                                             Module libxcb-icccm.so.4 without build-id.
                                             Module libxcb-cursor.so.0 without build-id.
                                             Module libxkbcommon-x11.so.0 without build-id.
                                             Module libunistring.so.5 without build-id.
                                             Module libselinux.so.1 without build-id.
                                             Module libpsl.so.5 without build-id.
                                             Module libssh2.so.1 without build-id.
                                             Module libidn2.so.0 without build-id.
                                             Module libnghttp2.so.14 without build-id.
                                             Module libngtcp2.so.16 without build-id.
                                             Module libngtcp2_crypto_ossl.so.0 without build-id.
                                             Module libnghttp3.so.9 without build-id.
                                             Module libduktape.so.207 without build-id.
                                             Module libogg.so.0 without build-id.
                                             Module libvorbis.so.0 without build-id.
                                             Module libgraphite2.so.3 without build-id.
                                             Module libexpat.so.1 without build-id.
                                             Module libpcre2-8.so.0 without build-id.
                                             Module libpxbackend-1.0.so without build-id.
                                             Module libbrotlicommon.so.1 without build-id.
                                             Module libkeyutils.so.1 without build-id.
                                             Module libkrb5support.so.0 without build-id.
                                             Module libcom_err.so.3 without build-id.
                                             Module libk5crypto.so.3 without build-id.
                                             Module libkrb5.so.3 without build-id.
                                             Module libltdl.so.7 without build-id.
                                             Module libvorbisfile.so.3 without build-id.
                                             Module liblzma.so.5 without build-id.
                                             Module libbz2.so.1 without build-id.
                                             Module libimobiledevice-glue-1.0.so.0 without build-id.
                                             Module libusbmuxd-2.0.so.7 without build-id.
                                             Module libGLdispatch.so.0 without build-id.
                                             Module libpcre2-16.so.0 without build-id.
                                             Module libb2.so.1 without build-id.
                                             Module libdouble-conversion.so.3 without build-id.
                                             Module libicudata.so.76 without build-id.
                                             Module libicuuc.so.76 without build-id.
                                             Module libicui18n.so.76 without build-id.
                                             Module libfreetype.so.6 without build-id.
                                             Module libmd4c.so.0 without build-id.
                                             Module libharfbuzz.so.0 without build-id.
                                             Module libpng16.so.16 without build-id.
                                             Module libfontconfig.so.1 without build-id.
                                             Module libEGL.so.1 without build-id.
                                             Module libvulkan.so without build-id.
                                             Module libproxy.so.1 without build-id.
                                             Module libz.so.1 without build-id.
                                             Module libzstd.so.1 without build-id.
                                             Module libbrotlidec.so.1 without build-id.
                                             Module libgssapi_krb5.so.2 without build-id.
                                             Module libgomp.so.1 without build-id.
                                             Module libxcb-keysyms.so.1 without build-id.
                                             Module libXfixes.so.3 without build-id.
                                             Module libxcb-res.so.0 without build-id.
                                             Module libcanberra.so.0 without build-id.
                                             Module libplist-2.0.so.4 without build-id.
                                             Module libimobiledevice-1.0.so.6 without build-id.
                                             Module libattr.so.1 without build-id.
                                             Module libacl.so.1 without build-id.
                                             Module libXdmcp.so.6 without build-id.
                                             Module libffi.so.8 without build-id.
                                             Module libXau.so.6 without build-id.
                                             Module libXext.so.6 without build-id.
                                             Module libgcc_s.so.1 without build-id.
                                             Module libstdc++.so.6 without build-id.
                                             Module libOpenGL.so.0 without build-id.
                                             Module libGLX.so.0 without build-id.
                                             Module libxkbcommon.so.0 without build-id.
                                             Module libX11.so.6 without build-id.
                                             Module libxcb-randr.so.0 without build-id.
                                             Module libxcb.so.1 without build-id.
                                             Stack trace of thread 4390:
                                             #0  0x00007f82ade9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                             #1  0x00007f82ade4265e raise (libc.so.6 + 0x4265e)
                                             #2  0x00007f82ade29350 abort (libc.so.6 + 0x29350)
                                             #3  0x00007f82ae6d7342 _Z6qAbortv (libQt6Core.so.6 + 0xd7342)
                                             #4  0x00007f82ae72ff81 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x12ff81)
                                             #5  0x00007f82ae6d8bd2 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xd8bd2)
                                             #6  0x00007f82aef48877 _ZL13init_platformRK7QStringS1_S1_RiPPc.cold (libQt6Gui.so.6 + 0x148877)
                                             #7  0x00007f82af003a82 _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt6Gui.so.6 + 0x203a82)
                                             #8  0x00007f82af0046e0 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt6Gui.so.6 + 0x2046e0)
                                             #9  0x00007f82ae7c787d _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x1c787d)
                                             #10 0x00007f82af0092dd _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x2092dd)
                                             #11 0x00007f82b15ad5b5 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x1ad5b5)
                                             #12 0x0000561ebe0ed7ce main (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x357ce)
                                             #13 0x00007f82ade2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                             #14 0x00007f82ade2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                             #15 0x0000561ebe0ee3e5 _start (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x363e5)
                                             ELF object binary architecture: AMD x86-64
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Main process exited, code=dumped, status=6/ABRT
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Failed with result 'core-dump'.
Mär 03 11:50:26 Yon systemd[3481]: Failed to start KDE Plasma Workspace.
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Scheduled restart job, restart counter is at 2.
Mär 03 11:50:26 Yon systemd[3481]: Starting KDE Plasma Workspace...
Mär 03 11:50:26 Yon systemd-coredump[4483]: Process 4474 (.plasmashell-wr) of user 1000 dumped core.
                                             
                                             Module libICE.so.6 without build-id.
                                             Module libSM.so.6 without build-id.
                                             Module libX11-xcb.so.1 without build-id.
                                             Module libxcb-xkb.so.1 without build-id.
                                             Module libxcb-shape.so.0 without build-id.
                                             Module libxcb-render.so.0 without build-id.
                                             Module libxcb-xfixes.so.0 without build-id.
                                             Module libxcb-sync.so.1 without build-id.
                                             Module libxcb-shm.so.0 without build-id.
                                             Module libxcb-render-util.so.0 without build-id.
                                             Module libxcb-image.so.0 without build-id.
                                             Module libxcb-util.so.1 without build-id.
                                             Module libxcb-icccm.so.4 without build-id.
                                             Module libxcb-cursor.so.0 without build-id.
                                             Module libxkbcommon-x11.so.0 without build-id.
                                             Module libunistring.so.5 without build-id.
                                             Module libselinux.so.1 without build-id.
                                             Module libpsl.so.5 without build-id.
                                             Module libssh2.so.1 without build-id.
                                             Module libidn2.so.0 without build-id.
                                             Module libnghttp2.so.14 without build-id.
                                             Module libngtcp2.so.16 without build-id.
                                             Module libngtcp2_crypto_ossl.so.0 without build-id.
                                             Module libnghttp3.so.9 without build-id.
                                             Module libduktape.so.207 without build-id.
                                             Module libogg.so.0 without build-id.
                                             Module libvorbis.so.0 without build-id.
                                             Module libgraphite2.so.3 without build-id.
                                             Module libexpat.so.1 without build-id.
                                             Module libpcre2-8.so.0 without build-id.
                                             Module libpxbackend-1.0.so without build-id.
                                             Module libbrotlicommon.so.1 without build-id.
                                             Module libkeyutils.so.1 without build-id.
                                             Module libkrb5support.so.0 without build-id.
                                             Module libcom_err.so.3 without build-id.
                                             Module libk5crypto.so.3 without build-id.
                                             Module libkrb5.so.3 without build-id.
                                             Module libltdl.so.7 without build-id.
                                             Module libvorbisfile.so.3 without build-id.
                                             Module liblzma.so.5 without build-id.
                                             Module libbz2.so.1 without build-id.
                                             Module libimobiledevice-glue-1.0.so.0 without build-id.
                                             Module libusbmuxd-2.0.so.7 without build-id.
                                             Module libGLdispatch.so.0 without build-id.
                                             Module libpcre2-16.so.0 without build-id.
                                             Module libb2.so.1 without build-id.
                                             Module libdouble-conversion.so.3 without build-id.
                                             Module libicudata.so.76 without build-id.
                                             Module libicuuc.so.76 without build-id.
                                             Module libicui18n.so.76 without build-id.
                                             Module libfreetype.so.6 without build-id.
                                             Module libmd4c.so.0 without build-id.
                                             Module libharfbuzz.so.0 without build-id.
                                             Module libpng16.so.16 without build-id.
                                             Module libfontconfig.so.1 without build-id.
                                             Module libEGL.so.1 without build-id.
                                             Module libvulkan.so without build-id.
                                             Module libproxy.so.1 without build-id.
                                             Module libz.so.1 without build-id.
                                             Module libzstd.so.1 without build-id.
                                             Module libbrotlidec.so.1 without build-id.
                                             Module libgssapi_krb5.so.2 without build-id.
                                             Module libgomp.so.1 without build-id.
                                             Module libxcb-keysyms.so.1 without build-id.
                                             Module libXfixes.so.3 without build-id.
                                             Module libxcb-res.so.0 without build-id.
                                             Module libcanberra.so.0 without build-id.
                                             Module libplist-2.0.so.4 without build-id.
                                             Module libimobiledevice-1.0.so.6 without build-id.
                                             Module libattr.so.1 without build-id.
                                             Module libacl.so.1 without build-id.
                                             Module libXdmcp.so.6 without build-id.
                                             Module libffi.so.8 without build-id.
                                             Module libXau.so.6 without build-id.
                                             Module libXext.so.6 without build-id.
                                             Module libgcc_s.so.1 without build-id.
                                             Module libstdc++.so.6 without build-id.
                                             Module libOpenGL.so.0 without build-id.
                                             Module libGLX.so.0 without build-id.
                                             Module libxkbcommon.so.0 without build-id.
                                             Module libX11.so.6 without build-id.
                                             Module libxcb-randr.so.0 without build-id.
                                             Module libxcb.so.1 without build-id.
                                             Stack trace of thread 4474:
                                             #0  0x00007f0f0e89fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                             #1  0x00007f0f0e84265e raise (libc.so.6 + 0x4265e)
                                             #2  0x00007f0f0e829350 abort (libc.so.6 + 0x29350)
                                             #3  0x00007f0f0f0d7342 _Z6qAbortv (libQt6Core.so.6 + 0xd7342)
                                             #4  0x00007f0f0f12ff81 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x12ff81)
                                             #5  0x00007f0f0f0d8bd2 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xd8bd2)
                                             #6  0x00007f0f0f948877 _ZL13init_platformRK7QStringS1_S1_RiPPc.cold (libQt6Gui.so.6 + 0x148877)
                                             #7  0x00007f0f0fa03a82 _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt6Gui.so.6 + 0x203a82)
                                             #8  0x00007f0f0fa046e0 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt6Gui.so.6 + 0x2046e0)
                                             #9  0x00007f0f0f1c787d _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x1c787d)
                                             #10 0x00007f0f0fa092dd _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x2092dd)
                                             #11 0x00007f0f11fad5b5 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x1ad5b5)
                                             #12 0x0000559ea898d7ce main (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x357ce)
                                             #13 0x00007f0f0e82b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                             #14 0x00007f0f0e82b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                             #15 0x0000559ea898e3e5 _start (/nix/store/cicd5j31sakav1sfi1qrzx1ipp6yjqad-plasma-workspace-6.6.1/bin/.plasmashell-wrapped + 0x363e5)
                                             ELF object binary architecture: AMD x86-64
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Main process exited, code=dumped, status=6/ABRT
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Failed with result 'core-dump'.
Mär 03 11:50:26 Yon systemd[3481]: Failed to start KDE Plasma Workspace.
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Scheduled restart job, restart counter is at 3.
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Start request repeated too quickly.
Mär 03 11:50:26 Yon systemd[3481]: plasma-plasmashell.service: Failed with result 'core-dump'.
Mär 03 11:50:26 Yon systemd[3481]: Failed to start KDE Plasma Workspace.

```

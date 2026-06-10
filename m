From: "Silzinc" <Silzinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: missing build-ids for shared objects
Date: Wed, 10 Jun 2026 06:05:30 +0000
Message-ID: <530223.c4667075255@nixpkgs.nixlore.dev>
In-Reply-To: <530223@nixpkgs.nixlore.dev>
References: <530223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530223#issuecomment-4667075255
X-GitHub-Login: Silzinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
           PID: 19722 (steamwebhelper)
           UID: 1000 (username)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-06-10 07:59:08 CEST (5min ago)
  Command Line: ./steamwebhelper -nocrashdialog -lang=fr_FR -cachedir=/home/username/.local/share/Steam/config/htmlcache -steampid=19301 -buildid=1780352834 -steamid=0 -logdir=/home/username/.local/share/Steam/logs -uimode=7 -startcount=0 -steamuniverse=Public -realm=Global -clientui=/home/username/.local/share/Steam/clientui -steampath=/home/username/.local/share/Steam/ubuntu12_32/steam -launcher=0 --valve-initial-threadpool-size=4 --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/username/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --disable-component-update --gaia-url=http://disabled.invalid --enable-features=PlatformHEVCDecoderSupport --disable-features=WinRetrieveSuggestionsOnlyOnDemand,SpareRendererForSitePerProcess,DcheckIsFatal,BlockPromptsIfIgnoredOften,ValveFFmpegAllowLowDelayHEVC
    Executable: /home/username/.local/share/Steam/ubuntu12_64/steamwebhelper
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/kitty-13631-0.scope
          Unit: user@1000.service
     User Unit: kitty-13631-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (username)
       Boot ID: 1f18538ec223444f97d605b1b1f0e31b
    Machine ID: d87a5d7f82554655b511f985236994ec
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.steamwebhelper.1000.1f18538ec223444f97d605b1b1f0e31b.19722.1781071148000000.zst (present)
  Size on Disk: 13.6M
       Message: Process 19722 (steamwebhelper) of user 1000 dumped core.
                
                Module /nix/store/bck1xkk9m0f60352gnjb512ix0n4x9qm-libxml2-2.15.2/lib/libxml2.so.16.1.2 without build-id.
                Module /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib/libstdc++.so.6.0.34 without build-id.
                Module /nix/store/9ks0gxl9ca51aihlr7vsvmqhmcf0nirf-libdisplay-info-0.3.0/lib/libdisplay-info.so.0.3.0 without build-id.
                Module /nix/store/d6vnmfmcz5b299180issiaad4m96wh8k-vulkan-loader-1.4.341.0/lib/libvulkan.so.1.4.341 without build-id.
                Module /nix/store/g273dhprbasws60m9867jdc5s2az689d-libpciaccess-0.19/lib/libpciaccess.so.0.11.1 without build-id.
                Module /nix/store/waz72vmxc8zk90qqvgg9ikhzdk1kzjy4-xz-5.8.3/lib/liblzma.so.5.8.3 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm_intel.so.1.133.0 without build-id.
                Module /nix/store/gd74vdpqzq0qmmikvmrf3r3kghhhnf50-zstd-1.5.7/lib/libzstd.so.1.5.7 without build-id.
                Module /nix/store/3lnvi6r17y9kki4r9klzvavranaz3131-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                Module /nix/store/51g7j72f4b65ywijai10sch1fb50bqmv-libxcb-keysyms-0.4.1/lib/libxcb-keysyms.so.1.0.0 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm_amdgpu.so.1.133.0 without build-id.
                Module /nix/store/2rb85vmsqq77i6zw3v0kb75y1rxvm5gc-libxshmfence-1.3.3/lib/libxshmfence.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-sync.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-randr.so.0.1.0 without build-id.
                Module /nix/store/wi85nybflfgkny549lc56s2cxfbkv4js-lm-sensors-3.6.2/lib/libsensors.so.5.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-xfixes.so.0.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-present.so.0.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-dri3.so.0.1.0 without build-id.
                Module /nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib/libXxf86vm.so.1.0.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-glx.so.0.0.0 without build-id.
                Module /nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib/libffi.so.8.2.0 without build-id.
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11-xcb.so.1.0.0 without build-id.
                Module /nix/store/bf6wgamqnl3c91iamlb1branrfcwwy7x-libunistring-1.4.2/lib/libunistring.so.5.2.1 without build-id.
                Module /nix/store/6qa00czc79b3nb6ld0mdyacfp2p1k3jx-libidn2-2.3.8/lib/libidn2.so.0.4.0 without build-id.
                Module /nix/store/vqyqaaar0dvcdbmzsap60r96n1va0idd-libpng-apng-1.6.56/lib/libpng16.so.16.56.0 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb-shm.so.0.0.0 without build-id.
                Module /nix/store/0hjbb0k3zn1y8fqm5sn0zfr2h5874qg1-libxdmcp-1.1.5/lib/libXdmcp.so.6.0.0 without build-id.
                Module /nix/store/0nrv9x54jzw1pyqz8kd53a6zckhc1zhn-libxau-1.0.12/lib/libXau.so.6.0.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/61a1nwx3w6rqyaisj5rn1sal1981apm7-zlib-1.3.2/lib/libz.so.1.3.2 without build-id.
                Module /nix/store/xyikkpwkyxx6syba3kfrr0h67ig5hwmn-gcc-15.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/jj27mc075js673vkgd8fy6xxr34n8n9i-libxcb-1.17.0/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/d8927sznk6qnqln6hl9p4d42h8pq49vg-expat-2.8.0/lib/libexpat.so.1.12.0 without build-id.
                Module /nix/store/vqdj7h2d94f494in371j7jwz8akymryi-mesa-libgbm-26.0.3/lib/libgbm.so.1.0.0 without build-id.
                Module /nix/store/8fbsxg75a01nm3ivxg8kl3zxd7wx34p2-libdrm-2.4.133/lib/libdrm.so.2.133.0 without build-id.
                Module /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/f9yj1bxn989y7fdrb4jaxd7kjrm3ajbk-libxfixes-6.0.2/lib/libXfixes.so.3.1.0 without build-id.
                Module /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib/libXext.so.6.4.0 without build-id.
                Stack trace of thread 19953:
                #0  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```
(I have just replaced my user name by `username` here...)

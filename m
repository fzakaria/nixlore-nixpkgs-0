From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Tue, 23 Dec 2025 02:46:27 +0000
Message-ID: <473054.c3684852903@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3684852903
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473054
- Attribute: `polar-bookshelf1`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).polar-bookshelf1.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/lbqqsdl4q5a5pwpg8rlffw1jkn642lpj-polar-bookshelf-1.100.13-amd64.deb.drv
building '/nix/store/lbqqsdl4q5a5pwpg8rlffw1jkn642lpj-polar-bookshelf-1.100.13-amd64.deb.drv'...
polar-bookshelf> structuredAttrs is enabled
polar-bookshelf> 
polar-bookshelf> trying https://downloads.sourceforge.net/polar-bookshelf.mirror/v1.100.13/polar-bookshelf-1.100.13-amd64.deb
polar-bookshelf>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
polar-bookshelf>                                  Dload  Upload   Total   Spent    Left  Speed
polar-bookshelf> 100   417 100   417   0     0  1761     0  --:--:-- --:--:-- --:--:--  1766
polar-bookshelf> 100 109.9M 100 109.9M   0     0  5036k     0   0:00:22  0:00:22 --:--:--  5472k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).polar-bookshelf1'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
polar-bookshelf1>           PosixPath('/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib'),
polar-bookshelf1>           PosixPath('/nix/store/7qaqp4nkvbxhpb8ymzqzg7n0z4bnn8i0-librsvg-2.61.3-dev/lib'),
polar-bookshelf1>           PosixPath('/nix/store/yba4slcxfgpwviaiji43gyq8skvjm4y1-librsvg-2.61.3/lib'),
polar-bookshelf1>           PosixPath('/nix/store/8q2582rd22xp8jlcg1xn1w219q5lx5xa-patchelf-0.15.2/lib'),
polar-bookshelf1>           PosixPath('/nix/store/l2xk4ac1wx9c95kpp8vymv9r9yn57fvh-update-autotools-gnu-config-scripts-hook/lib'),
polar-bookshelf1>           PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
polar-bookshelf1>           PosixPath('/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/lib'),
polar-bookshelf1>           PosixPath('/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/lib'),
polar-bookshelf1>           PosixPath('/nix/store/8rwkhrlbwipydp6d9hc2ik481xx694i6-dconf-0.49.0-lib/lib'),
polar-bookshelf1>           PosixPath('/nix/store/21fxbdc2kbhr9glvdhfmk80fl4xra4d9-alsa-lib-1.2.14-dev/lib'),
polar-bookshelf1>           PosixPath('/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib'),
polar-bookshelf1>           PosixPath('/nix/store/srwp5rjhq09hqmc9mmcwdqg8xcs2whsq-libxscrnsaver-1.2.5/lib'),
polar-bookshelf1>           PosixPath('/nix/store/6iqsjmsm04msnv5bia1d6fp35nfjz9zf-libxtst-1.2.5/lib'),
polar-bookshelf1>           PosixPath('/nix/store/v3y369a1a0vx7c4af1w4q1pq9r9417hx-nspr-4.38.2-dev/lib'),
polar-bookshelf1>           PosixPath('/nix/store/8hm6kz26gq7cfaw07lg8vs5632abrmdm-nspr-4.38.2/lib'),
polar-bookshelf1>           PosixPath('/nix/store/pkvpy32vagymrhnyzhxm7rcdf8mi0iar-nss-3.112.2-dev/lib'),
polar-bookshelf1>           PosixPath('/nix/store/3qix2clbn8ic79pl0z6y8w08c7a1yg0s-nss-3.112.2/lib')],
polar-bookshelf1>  'paths': [PosixPath('/nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13')],
polar-bookshelf1>  'recursive': True,
polar-bookshelf1>  'runtime_dependencies': []}
polar-bookshelf1> setting interpreter of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/bin/polar-bookshelf
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/bin/polar-bookshelf
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/lib/libEGL.so
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/lib/libGLESv2.so
polar-bookshelf1>     libX11.so.6 -> found: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib
polar-bookshelf1>     libxcb.so.1 -> found: /nix/store/9babi8y8p9crps6l8sz5gr5xm5fljw1h-libxcb-1.17.0/lib
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib:/nix/store/9babi8y8p9crps6l8sz5gr5xm5fljw1h-libxcb-1.17.0/lib:/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/lib/libffmpeg.so
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting interpreter of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/chrome-sandbox
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/chrome-sandbox
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting interpreter of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/polar-bookshelf.bin
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/polar-bookshelf.bin
polar-bookshelf1>     libffmpeg.so -> found: /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/lib
polar-bookshelf1>     libgobject-2.0.so.0 -> found: /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib
polar-bookshelf1>     libglib-2.0.so.0 -> found: /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib
polar-bookshelf1>     libgio-2.0.so.0 -> found: /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib
polar-bookshelf1>     libX11.so.6 -> found: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib
polar-bookshelf1>     libX11-xcb.so.1 -> found: /nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib
polar-bookshelf1>     libxcb.so.1 -> found: /nix/store/9babi8y8p9crps6l8sz5gr5xm5fljw1h-libxcb-1.17.0/lib
polar-bookshelf1>     libXcomposite.so.1 -> found: /nix/store/qf962z4wzmjpscpzpk15y0kqy9j2ak6s-libxcomposite-0.4.6/lib
polar-bookshelf1>     libXcursor.so.1 -> found: /nix/store/ldl1g8r8jfhjv4asb7zkr7ljpgk7q6dv-libxcursor-1.2.3/lib
polar-bookshelf1>     libXdamage.so.1 -> found: /nix/store/hnqyva9af3c6l20j59z0h32j670fb3z4-libxdamage-1.1.6/lib
polar-bookshelf1>     libXext.so.6 -> found: /nix/store/55071y2xjibw8f317scvlg788w31k7k8-libxext-1.3.6/lib
polar-bookshelf1>     libXfixes.so.3 -> found: /nix/store/i6mb757zbagjs50kh7n9sk51f7wsr5f3-libxfixes-6.0.2/lib
polar-bookshelf1>     libXi.so.6 -> found: /nix/store/xg9763xyrnkxhvqgvxdbfiwxnmz391rx-libxi-1.8.2/lib
polar-bookshelf1>     libXrender.so.1 -> found: /nix/store/dgjd3hf8ny62vbjg10w64x4jwm7cv81k-libxrender-0.9.12/lib
polar-bookshelf1>     libXtst.so.6 -> found: /nix/store/6iqsjmsm04msnv5bia1d6fp35nfjz9zf-libxtst-1.2.5/lib
polar-bookshelf1>     libnss3.so -> found: /nix/store/3qix2clbn8ic79pl0z6y8w08c7a1yg0s-nss-3.112.2/lib
polar-bookshelf1>     libnssutil3.so -> found: /nix/store/3qix2clbn8ic79pl0z6y8w08c7a1yg0s-nss-3.112.2/lib
polar-bookshelf1>     libsmime3.so -> found: /nix/store/3qix2clbn8ic79pl0z6y8w08c7a1yg0s-nss-3.112.2/lib
polar-bookshelf1>     libnspr4.so -> found: /nix/store/8hm6kz26gq7cfaw07lg8vs5632abrmdm-nspr-4.38.2/lib
polar-bookshelf1>     libgdk_pixbuf-2.0.so.0 -> found: /nix/store/cfnas28yx8ni9izjmk3f9hgwzin798nl-gdk-pixbuf-2.44.4/lib
polar-bookshelf1>     libgtk-3.so.0 -> found: /nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib
polar-bookshelf1>     libgdk-3.so.0 -> found: /nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib
polar-bookshelf1>     libpangocairo-1.0.so.0 -> found: /nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib
polar-bookshelf1>     libpango-1.0.so.0 -> found: /nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib
polar-bookshelf1>     libatk-1.0.so.0 -> found: /nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib
polar-bookshelf1>     libcairo.so.2 -> found: /nix/store/0ci3da6db19gckz0i5j3br992cspvlz1-cairo-1.18.4/lib
polar-bookshelf1>     libdbus-1.so.3 -> found: /nix/store/ibgwqf5qna1cy3gc30w27dcjvij60ick-dbus-1.14.10-lib/lib
polar-bookshelf1>     libexpat.so.1 -> found: /nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib
polar-bookshelf1>     libuuid.so.1 -> found: /nix/store/mzl19fy0j4fl395z3pbkwxcmkxi1733v-util-linux-minimal-2.41.2-lib/lib
polar-bookshelf1>     libXrandr.so.2 -> found: /nix/store/llr8wn0a3q8vfrg6i7vr2l2k66izm56a-libxrandr-1.5.4/lib
polar-bookshelf1>     libXss.so.1 -> found: /nix/store/srwp5rjhq09hqmc9mmcwdqg8xcs2whsq-libxscrnsaver-1.2.5/lib
polar-bookshelf1>     libasound.so.2 -> found: /nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib
polar-bookshelf1>     libatk-bridge-2.0.so.0 -> found: /nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib
polar-bookshelf1>     libatspi.so.0 -> found: /nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib
polar-bookshelf1>     libcups.so.2 -> found: /nix/store/yp9c76fj59a9lcn4afp4rylrhjzqk129-cups-2.4.14-lib/lib
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/lib:/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib:/nix/store/ja09m2gfni7pqk4bsrhjb8y9cq74rspp-libx11-1.8.12/lib:/nix/store/9babi8y8p9crps6l8sz5gr5xm5fljw1h-libxcb-1.17.0/lib:/nix/store/qf962z4wzmjpscpzpk15y0kqy9j2ak6s-libxcomposite-0.4.6/lib:/nix/store/ldl1g8r8jfhjv4asb7zkr7ljpgk7q6dv-libxcursor-1.2.3/lib:/nix/store/hnqyva9af3c6l20j59z0h32j670fb3z4-libxdamage-1.1.6/lib:/nix/store/55071y2xjibw8f317scvlg788w31k7k8-libxext-1.3.6/lib:/nix/store/i6mb757zbagjs50kh7n9sk51f7wsr5f3-libxfixes-6.0.2/lib:/nix/store/xg9763xyrnkxhvqgvxdbfiwxnmz391rx-libxi-1.8.2/lib:/nix/store/dgjd3hf8ny62vbjg10w64x4jwm7cv81k-libxrender-0.9.12/lib:/nix/store/6iqsjmsm04msnv5bia1d6fp35nfjz9zf-libxtst-1.2.5/lib:/nix/store/3qix2clbn8ic79pl0z6y8w08c7a1yg0s-nss-3.112.2/lib:/nix/store/8hm6kz26gq7cfaw07lg8vs5632abrmdm-nspr-4.38.2/lib:/nix/store/cfnas28yx8ni9izjmk3f9hgwzin798nl-gdk-pixbuf-2.44.4/lib:/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib:/nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib:/nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib:/nix/store/0ci3da6db19gckz0i5j3br992cspvlz1-cairo-1.18.4/lib:/nix/store/ibgwqf5qna1cy3gc30w27dcjvij60ick-dbus-1.14.10-lib/lib:/nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib:/nix/store/mzl19fy0j4fl395z3pbkwxcmkxi1733v-util-linux-minimal-2.41.2-lib/lib:/nix/store/llr8wn0a3q8vfrg6i7vr2l2k66izm56a-libxrandr-1.5.4/lib:/nix/store/srwp5rjhq09hqmc9mmcwdqg8xcs2whsq-libxscrnsaver-1.2.5/lib:/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib:/nix/store/yp9c76fj59a9lcn4afp4rylrhjzqk129-cups-2.4.14-lib/lib:/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/swiftshader/libGLESv2.so
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/swiftshader/libvk_swiftshader.so
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> searching for dependencies of /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/share/polar-bookshelf/swiftshader/libEGL.so
polar-bookshelf1>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
polar-bookshelf1> auto-patchelf: 0 dependencies could not be satisfied
polar-bookshelf1> rewriting symlink /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13/bin/.polar-bookshelf-wrapped to be relative to /nix/store/npbi401k51g5swafh7a2icxrny6f22mm-polar-bookshelf1-1.100.13
```

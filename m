From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 2.1.5.1 -> 2.1.6; indilib-3rdparty: 2.1.5.1 -> 2.1.6.2
Date: Fri, 10 Oct 2025 22:06:36 +0000
Message-ID: <450734.c3392453816@nixpkgs.nixlore.dev>
In-Reply-To: <450734@nixpkgs.nixlore.dev>
References: <450734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450734#issuecomment-3392453816
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phd2 fails because of missing cmake 4 fix
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450734`
Commit: `d4a94133de6254326c822434baad78b94092ce04`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- phd2

  :white_check_mark: 56 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full
- indi-full-nonfree
- indi-with-drivers
- indilib
- kstars
- stellarium

---

Error logs: `x86_64-linux`

phd2
<pre>-- Performing Test HAS_CXX11_FLAG
-- Performing Test HAS_CXX11_FLAG - Success
-- Performing Test HAS_CXX0X_FLAG
-- Performing Test HAS_CXX0X_FLAG - Success
-- PHD2 version &#x27;2.6.13&#x27; (extracted from source)
-- Found PkgConfig: /nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config (found version &quot;0.29.2&quot;)
-- [thirdparty] untarring cfitsio
-- Found CURL: /nix/store/y8n3yqamx85486qd3awiv91s55abkymc-curl-8.16.0/lib/libcurl.so (found version &quot;8.16.0&quot;)
-- using libcurl /nix/store/y8n3yqamx85486qd3awiv91s55abkymc-curl-8.16.0/lib/libcurl.so
CMake Error at build/external_libs_deflate/gtest-1.7.0/CMakeLists.txt:43 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

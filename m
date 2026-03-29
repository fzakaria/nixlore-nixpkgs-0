From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 29 Mar 2026 14:59:07 +0000
Message-ID: <485812.c4150323653@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4150323653
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I updated my flake lock (including unstable, which is where my IDEA is at) and ran `home-manager switch` and it seems working now.
The weird thing is, my IDE version already was `IntelliJ IDEA 2025.3.3  Build #IU-253.31033.145`

Home manager diff
<pre>Version 516 -> 517:
  abseil-cpp: ∅ → 20260107.1, +54.5 KiB
  acl: -125.2 KiB
  alsa-lib: 1.2.15.1 → ∅, -1824.2 KiB
  alsa-topology-conf: -336.1 KiB
  alsa-ucm-conf: 1.2.15.1 → ∅, -837.0 KiB
  at-spi2-core: -2290.7 KiB
  attr: -90.5 KiB
  audit: -420.4 KiB
  avahi: -1615.2 KiB
  bash: -1813.3 KiB
  bash-interactive: -7242.0 KiB
  brotli: -961.9 KiB
  bzip2: -86.9 KiB
  cairo: -2116.5 KiB
  cdparanoia-III: -366.9 KiB
  coreutils: -1675.7 KiB
  cups: -4794.6 KiB
  curl: -1177.2 KiB
  dav1d: -2584.2 KiB
  db: -3615.5 KiB
  dbus: -1023.6 KiB
  dconf: -324.5 KiB
  dejavu-fonts-minimal: -742.6 KiB
  direnv: -56.2 KiB
  dotnet-sdk: 10.0.103 → 10.0.105, +80.9 KiB
  dotnet-sdk-wrapped: 10.0.103 → 10.0.105
  dotnet-vmr: 10.0.3 → 10.0.5
  electron: ∅ → 40.8.2
  electron-unwrapped: ∅ → 40.8.2, +308076.8 KiB
  elfutils: -4124.6 KiB
  ell: 0.81 → 0.82
  expat: -300.5 KiB
  ffmpeg-headless: +8.2 KiB
  fftw-double: +3953.6 KiB
  fftw-single: -4179.3 KiB
  file: -8541.9 KiB
  firefox: 148.0.2 → 149.0
  firefox-unwrapped: 148.0.2 → 149.0, +3047.3 KiB
  flac: -778.8 KiB
  flite: -61897.2 KiB
  fontconfig: -1670.8 KiB
  freetype: -2168.4 KiB
  fribidi: -162.5 KiB
  gcc: -10265.0 KiB
  gdbm: -448.6 KiB
  gdk-pixbuf: -2887.4 KiB
  getent-glibc: 2.42-51 → ∅
  giflib: -407.5 KiB
  glib: -15433.7 KiB
  glibc: -29705.1 KiB
  glibc-locales: -227758.3 KiB
  gmp-with-cxx: -1530.1 KiB
  gnugrep: -932.4 KiB
  gnused: -718.3 KiB
  gnutar: -2782.1 KiB
  gnutls: -3435.6 KiB
  gobject-introspection: -1215.0 KiB
  graphene: -182.5 KiB
  graphite2: -228.0 KiB
  gsettings-desktop-schemas: -5930.8 KiB
  gst-plugins-base: -8949.1 KiB
  gstreamer: -6034.9 KiB
  gtk+3: -42197.3 KiB
  gzip: -156.1 KiB
  harfbuzz: -3727.3 KiB
  hwdata: 0.404 → ∅, -10032.0 KiB
  icu4c: -39133.8 KiB
  iso-codes: -23124.2 KiB
  json-c: -244.8 KiB
  json-glib: -662.9 KiB
  keyutils: -41.8 KiB
  kmod: -325.6 KiB
  krb5: -2816.3 KiB
  lame: -348.7 KiB
  lcms2: -484.3 KiB
  lerc: -850.3 KiB
  libaom: -8650.9 KiB
  libapparmor: -590.3 KiB
  libarchive: -950.0 KiB
  libbluray: 1.4.0 → 1.4.1, +14.9 KiB
  libcap: -73.4 KiB
  libcap-ng: -125.0 KiB
  libdaemon: -41.0 KiB
  libdatrie: -42.2 KiB
  libdecor: -203.0 KiB
  libdeflate: -458.6 KiB
  libdrm: -1641.7 KiB
  libepoxy: -1708.3 KiB
  libevent: -861.7 KiB
  libffi: -72.1 KiB
  libgcrypt: -1806.4 KiB
  libglvnd: -4774.0 KiB
  libgpg-error: -860.0 KiB
  libheif: ∅ → 1.21.2, +216.7 KiB
  libidn2: -368.3 KiB
  libjpeg-turbo: -2009.3 KiB
  libldac-dec: ∅ → 0.0.2-unstable-2024-11-12, +51.5 KiB
  libmpg123: -1112.3 KiB
  libogg: -47.0 KiB
  libopus: -501.2 KiB
  libpciaccess: -163.5 KiB
  libpng-apng: -269.3 KiB
  libpq: 18.1 → ∅
  libpsl: -114.9 KiB
  libpulseaudio: -4808.7 KiB
  libseccomp: -193.8 KiB
  libsecret: -672.1 KiB
  libselinux: -687.0 KiB
  libsndfile: -644.6 KiB
  libsoup: 3.6.5 → ∅, -1165.0 KiB
  libssh2: -326.6 KiB
  libtasn1: -95.8 KiB
  libthai: -637.0 KiB
  libtheora: -675.4 KiB
  libtiff: -739.2 KiB
  libtool: -57.0 KiB
  libunistring: -2030.2 KiB
  libunwind: -267.6 KiB
  libusb: -158.0 KiB
  libuv: ∅ → 1.52.0
  libvmaf: -2726.3 KiB
  libvorbis: -1088.9 KiB
  libvpx: 1.15.2 → ∅, +24.5 KiB
  libwebp: -3471.2 KiB
  libx11: -2637.4 KiB
  libxau: -27.1 KiB
  libxcb: -1415.3 KiB
  libxcomposite: -25.1 KiB
  libxcrypt: -141.0 KiB
  libxcursor: -77.9 KiB
  libxdamage: -17.9 KiB
  libxdmcp: -31.2 KiB
  libxext: -93.7 KiB
  libxfixes: -33.9 KiB
  libxft: -151.0 KiB
  libxi: -87.7 KiB
  libxinerama: -21.7 KiB
  libxkbcommon: -1014.4 KiB
  libxml2: -1421.9 KiB
  libxrandr: -62.6 KiB
  libxrender: -53.2 KiB
  libxtst: -117.6 KiB
  libxv: -31.4 KiB
  libxxf86vm: -40.6 KiB
  linux-pam: -1883.4 KiB
  lzo: -159.7 KiB
  mailcap: -116.6 KiB
  md4c: -219.6 KiB
  mesa-libgbm: -58.2 KiB
  mpdecimal: -220.9 KiB
  ncurses: -3779.8 KiB
  nettle: -723.5 KiB
  nghttp2: -225.3 KiB
  nghttp3: -227.6 KiB
  ngtcp2: -487.5 KiB
  nss: 3.121 → 3.122
  openapv: 0.2.1.0 → 0.2.1.1
  openjdk: -664329.6 KiB
  openjdk-headless: -53.3 KiB
  openssl: -9081.5 KiB
  orc: -844.3 KiB
  p11-kit: -5846.2 KiB
  pango: -907.9 KiB
  pciutils: -16.2 KiB
  pcre2: -2009.4 KiB
  perl: -56355.4 KiB
  perl5.42.0-Clone: -22.0 KiB
  perl5.42.0-Crypt-URandom: 0.54 → 0.55
  perl5.42.0-Encode-Locale: -15.1 KiB
  perl5.42.0-File-Listing: -17.2 KiB
  perl5.42.0-HTML-Parser: -154.1 KiB
  perl5.42.0-HTML-Tagset: -15.7 KiB
  perl5.42.0-HTTP-CookieJar: -25.5 KiB
  perl5.42.0-HTTP-Cookies: -40.4 KiB
  perl5.42.0-HTTP-Daemon: -33.6 KiB
  perl5.42.0-HTTP-Date: -15.1 KiB
  perl5.42.0-HTTP-Message: -141.9 KiB
  perl5.42.0-HTTP-Negotiate: -19.2 KiB
  perl5.42.0-IO-HTML: -22.2 KiB
  perl5.42.0-LWP-MediaTypes: -58.8 KiB
  perl5.42.0-Net-HTTP: -37.8 KiB
  perl5.42.0-Test-Fatal: -18.5 KiB
  perl5.42.0-Test-Needs: -11.5 KiB
  perl5.42.0-TimeDate: -88.1 KiB
  perl5.42.0-Try-Tiny: -23.6 KiB
  perl5.42.0-URI: -158.1 KiB
  perl5.42.0-WWW-RobotRules: -18.5 KiB
  perl5.42.0-libwww-perl: -292.3 KiB
  pipewire: 1.4.10 → 1.6.2, +1164.6 KiB
  pixman: -858.3 KiB
  publicsuffix-list: -327.2 KiB
  python3: -109346.6 KiB
  readline: -494.5 KiB
  rmpc: +37.2 KiB
  sbc: ∅ → 2.2
  soxr: -298.4 KiB
  spandsp: +983.9 KiB
  speexdsp: -78.5 KiB
  sqlite: -5718.5 KiB
  systemd: 259 → 259.3, +83.1 KiB
  systemd-minimal: 259 → ∅, -19522.6 KiB
  systemd-minimal-libs: 259 → ∅, -3698.7 KiB
  thunderbird: 148.0 → 148.0.1
  thunderbird-unwrapped: 148.0 → 148.0.1, +9.5 KiB
  tinysparql: -4799.7 KiB
  tremor-unstable: -132.7 KiB
  tzdata: -2099.0 KiB
  unbound: -1141.5 KiB
  unixODBC: -1105.4 KiB
  unixobcd: ∅ → 2.3.12, +1105.4 KiB
  util-linux-minimal: -2393.3 KiB
  vulkan-loader: -683.8 KiB
  wavpack: ∅ → 5.9.0
  wayland: -259.6 KiB
  webkitgtk: 2.50.5+abi=4.1 → 2.50.6+abi=4.1, +65.8 KiB
  which: -46.3 KiB
  xgcc: -193.0 KiB
  xkeyboard-config: -10536.1 KiB
  xz: -837.8 KiB
  zlib: -275.5 KiB
  zstd: -1174.0 KiB</pre>

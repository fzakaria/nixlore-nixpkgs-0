From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Wed, 13 Aug 2025 01:28:19 +0000
Message-ID: <433122.c3181897113@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3181897113
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a quick `rg 'separateDebugInfo =' -l | xargs grep cmake -l` i managed to enumerate the following likely affected packages:

Details
bambu-studio
capnproto
clang
foundationdb
g2o
gdk-pixbuf
kdePackages.kio-extras-kf5
kdePackages.qtbase
kdePackages.qtwebengine
lib60870
libiec61850
libnats-c
librest_1_0
libuv
neovim-unwrapped
obs-studio
openssl_3_5
openssl_3
openssl_1_1
openssl_legacy
openssl
orca-slicer
prusa-slicer
python313Packages.root
python313Packages.rpm
python312Packages.root
python312Packages.rpm
qt6Packages.qtbase
qt6Packages.qtwebengine
qt6.qtbase
qt6.qtwebengine
quickshell
root
rpm
shader-slang
vulkan-validation-layers
webkitgtk_6_0
webkitgtk_4_1
webkitgtk_4_0

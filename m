From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.libplasma
Date: Tue, 02 Dec 2025 13:15:20 +0000
Message-ID: <458839.c3601999519@nixpkgs.nixlore.dev>
In-Reply-To: <458839@nixpkgs.nixlore.dev>
References: <458839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458839#issuecomment-3601999519
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is in the generation of `build/src/declarativeimports/plasmaextracomponents/.rcc/qmlcache/plasmaextracomponentsplugin_qml/BasicPlasmoidHeading_qml.cpp` from `./src/declarativeimports/plasmaextracomponents/qml/BasicPlasmoidHeading.qml`. For 6.5.3, the methods not consistently generated are for `visible at line 127, column 13` and `text at line 128, column 13`.

Filed upstream as https://bugs.kde.org/show_bug.cgi?id=512868

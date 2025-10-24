From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtbase - materialgram & telegram-desktop & more packages on darwin
Date: Fri, 24 Oct 2025 09:27:12 +0000
Message-ID: <455059.c3442092984@nixpkgs.nixlore.dev>
In-Reply-To: <455059@nixpkgs.nixlore.dev>
References: <455059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455059#issuecomment-3442092984
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alapshin

after fixing withWayland, there is another issue. https://github.com/NixOS/nixpkgs/pull/455171#issuecomment-3441944338 
```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
FWNetwork
    linked by target "Network" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/network
    linked by target "QAppleNetworkInformationPlugin" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/plugins/networkinformatio>
```

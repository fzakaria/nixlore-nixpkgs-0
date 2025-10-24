From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: set withWayland to isLinux
Date: Fri, 24 Oct 2025 13:42:04 +0000
Message-ID: <455171.c3443227784@nixpkgs.nixlore.dev>
In-Reply-To: <455171@nixpkgs.nixlore.dev>
References: <455171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455171#issuecomment-3443227784
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
> Please set them or make sure they are set and tested correctly in the CMake files:
> FWNetwork
>     linked by target "Network" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/network
>     linked by target "QAppleNetworkInformationPlugin" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/plugins/networkinformatio>
> ```

I cannot figure out how to fix FWNetwork dependency error. wait for someone who knows darwin

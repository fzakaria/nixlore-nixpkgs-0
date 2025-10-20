From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Mon, 20 Oct 2025 20:12:14 +0000
Message-ID: <449880.c3423565664@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3423565664
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are running out of disk. The package is still expensive to build, but at the same time it gets cached on nixpkgs channels.

I believe nixpkgs caches don't contain the build output (I have to build it locally), since Hydra fails -- https://hydra.nixos.org/build/310038468/nixlog/1 says:
> OSError: [Errno 28] No space left on device

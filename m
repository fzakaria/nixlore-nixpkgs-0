From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero-{cli,gui}: 0.18.4.3 -> 0.18.4.4
Date: Mon, 01 Dec 2025 08:15:35 +0000
Message-ID: <464844.c3595198183@nixpkgs.nixlore.dev>
In-Reply-To: <464844@nixpkgs.nixlore.dev>
References: <464844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464844#issuecomment-3595198183
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The trezor source tree is now vendored, so the external repo is no longer required.

No?
```
monero-cli> CMake Warning at cmake/CheckTrezor.cmake:130 (message):
monero-cli>   Trezor protobuf messages could not be regenerated (err=1, python ).OUT: ,
monero-cli>   ERR: Traceback (most recent call last):
monero-cli> 
monero-cli>     File "/build/source/src/device_trezor/trezor/tools/build_protob.py", line 20, in <module>
monero-cli>       raise ValueError(
monero-cli>       ...<2 lines>...
monero-cli>       )
monero-cli> 
monero-cli>   ValueError: trezor-common submodule seems to be missing.
monero-cli> 
monero-cli>   Use "git submodule update --init --recursive" to retrieve it.
monero-cli> 
monero-cli>   .Please read src/device_trezor/trezor/tools/README.md
monero-cli> Call Stack (most recent call first):
monero-cli>   CMakeLists.txt:704 (include)
monero-cli> 
monero-cli> 
```

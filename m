From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-media-driver: allow disabling unfree code, fix license
Date: Sat, 14 Nov 2026 00:58:13 +0000
Message-ID: <587674.c6868932652@nixpkgs.nixlore.dev>
In-Reply-To: <587674@nixpkgs.nixlore.dev>
References: <587674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587674#issuecomment-6868932652
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Suggestions addressed, feel free to take another look.

For `-DBUILD_KERNELS=ON` we need a `cmc` binary, which appears to be hosted [here](https://github.com/intel/cm-compiler), which we don't seem to have packaged (only thing we're missing). It appears to be some fork of LLVM and Clang for their special shader language or whatever.

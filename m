From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime: add intel-graphics-compiler to the ocloc rpath
Date: Thu, 29 Oct 2026 07:28:17 +0000
Message-ID: <580150.c6490694779@nixpkgs.nixlore.dev>
In-Reply-To: <580150@nixpkgs.nixlore.dev>
References: <580150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580150#issuecomment-6490694779
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The review failures (unified-memory-framework tests, intel-llvm docs) also happen on master. With both disabled everything builds, so this should be ready to merge.

UMF fails on Hydra (https://hydra.nixos.org/build/350713869). The intel-llvm docs failure is hidden there behind UMF, and I reproduced it locally on master.

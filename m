From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: update to accept clr.localGpuTargets alongside clr.gpuTargets
Date: Sun, 04 Oct 2026 04:08:02 +0000
Message-ID: <570044.c5976422979@nixpkgs.nixlore.dev>
In-Reply-To: <570044@nixpkgs.nixlore.dev>
References: <570044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570044#issuecomment-5976422979
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: the 'supported gpus' for rocm are a bit wonky. Upstream has this https://github.com/icl-utk-edu/magma/issues/11 and https://github.com/icl-utk-edu/magma/issues/90. Doing testing locally to patch out that list in cmake appears to make no difference in the build time or output size of the package. If the package just delegates to ~rocm it's also much wider than the current compatibility matrix https://rocm.docs.amd.com/en/docs-7.2.3/compatibility/compatibility-matrix.html

(makes this change more about least surprise than known to be required)

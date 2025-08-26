From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: use system onnxruntime, make profiling phase cheaper, prune patches
Date: Tue, 26 Aug 2025 04:58:53 +0000
Message-ID: <436667.c3222623290@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667#issuecomment-3222623290
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone uses firefox for loongarch64 from nixpkgs?  That's a surprise to me.  I wouldn't expect such heavy packages to build for platforms where we have (basically) no coverage in CI+Hydra.  It's so easy to sneak at least a tiny incompatibility somewhere in the huge build closure.

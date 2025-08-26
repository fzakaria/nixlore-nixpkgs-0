From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: use system onnxruntime, make profiling phase cheaper, prune patches
Date: Tue, 26 Aug 2025 19:44:22 +0000
Message-ID: <436667.c3225514455@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667#issuecomment-3225514455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25.05 it still wasn't enough to get ISO under limit:
https://hydra.nixos.org/build/306062350
but the FF closure itself probably isn't a big deal; we were just very close to the limit to begin with.

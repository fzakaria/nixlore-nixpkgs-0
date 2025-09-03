From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Wed, 03 Sep 2025 16:40:14 +0000
Message-ID: <439898.c3249982070@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3249982070
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry! I skimmed this as that PR unbreaks the same package and I was just looking at it, but you're on stable.

Are you applying any overlays or nixpkgs config (cudaSupport)? `nix build github:nixos/nixpkgs/nixos-25.05#python312Packages.rapidocr-onnxruntime` is cached for me and doesn't even need to build locally.

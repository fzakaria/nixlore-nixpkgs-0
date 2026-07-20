From: "nil-vr" <nil-vr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Mon, 20 Jul 2026 05:00:12 +0000
Message-ID: <459868.c5018937353@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-5018937353
X-GitHub-Login: nil-vr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencvsharp needs to be updated to 4.13 to work with 26.05 and unstable.

This opencvsharp derivation doesn't build if your opencv has cuda enabled. I needed to add `cudaPackages.cuda_cudart` and `cudaPackages.cuda_nvcc`. I don't know why it's like that or if there's a standard way that opencv binding packages are supposed to inherit these dependencies.

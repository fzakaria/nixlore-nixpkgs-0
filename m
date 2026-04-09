From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.flash-attn (with CUDA)
Date: Thu, 09 Apr 2026 22:20:28 +0000
Message-ID: <508320.c4218019064@nixpkgs.nixlore.dev>
In-Reply-To: <508320@nixpkgs.nixlore.dev>
References: <508320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508320#issuecomment-4218019064
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re Hydra: Global searches often time out. Try searching in a jobset instead: https://hydra.nixos.org/jobset/nixpkgs/unstable#tabs-jobs

Although in this case, you won't find flash-attn there because it's marked as broken except if `cudaSupport` is enabled, which isn't the case on Hydra IIRC.

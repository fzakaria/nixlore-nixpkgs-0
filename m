From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Fri, 07 Nov 2025 16:28:27 +0000
Message-ID: <459159.c3503524541@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3503524541
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tested it with another model (ViT-L-16-SigLIP2-384__webli) and it is working fine. Maybe the previous model was not completly downloaded or damaged. Anyway, it works now as intendent and the issue with Matplotlib is upstream (I added the env var and the warning is gone).
Actually my server applies the smart search job. When this is done, I will try face recognisation again.

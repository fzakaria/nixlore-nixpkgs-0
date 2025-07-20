From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sun, 20 Jul 2025 01:51:44 +0000
Message-ID: <426639.c3092688234@nixpkgs.nixlore.dev>
In-Reply-To: <426639@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#issuecomment-3092688234
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can, they still build with CUDA -- those eval failures should only occur if ROCm support is enabled. However, the only consumer of Magma in-tree is PyTorch, and IIRC it only builds with the latest... so I suppose the removal is actually for the best :)

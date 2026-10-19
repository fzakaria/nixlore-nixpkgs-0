From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: more durable HIP patching
Date: Mon, 19 Oct 2026 10:59:37 +0000
Message-ID: <574457.c6265640375@nixpkgs.nixlore.dev>
In-Reply-To: <574457@nixpkgs.nixlore.dev>
References: <574457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574457#issuecomment-6265640375
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should remove patching blender and instead wrap it instead, setting LD_LIBRARY_PATH and PATH.
That way the main blender build can be the same one with and without ROCm and shared in the cache.

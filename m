From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: cannot compile with CUDA support (Could not find nvcc)
Date: Mon, 11 Aug 2025 23:19:55 +0000
Message-ID: <432731.c3177169150@nixpkgs.nixlore.dev>
In-Reply-To: <432731@nixpkgs.nixlore.dev>
References: <432731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432731#issuecomment-3177169150
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake can’t find nvcc because the CUDA toolkit isn’t in the build environment. You should set `CUDAToolkit_ROOT` to the path of your installed CUDA toolkit.

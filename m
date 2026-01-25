From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blas, lapack: Unsupported CUDA and ROCm providers
Date: Sun, 25 Jan 2026 18:31:35 +0000
Message-ID: <442509.c3797062995@nixpkgs.nixlore.dev>
In-Reply-To: <442509@nixpkgs.nixlore.dev>
References: <442509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442509#issuecomment-3797062995
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually fit? Our rocblas doesn't provide a libblas.so interface so it couldn't work as a drop in here. It only exposes HIP specific APIs.

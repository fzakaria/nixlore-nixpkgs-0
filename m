From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: rocblaslt error: Cannot read TensileLibrary_lazy_gfx1100.dat: No such file or directory
Date: Sat, 16 Aug 2025 20:18:08 +0000
Message-ID: <434280.c3193886760@nixpkgs.nixlore.dev>
In-Reply-To: <434280@nixpkgs.nixlore.dev>
References: <434280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434280#issuecomment-3193886760
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

env var `ROCBLAS_USE_HIPBLASLT=0` might work around this

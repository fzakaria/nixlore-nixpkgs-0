From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triton-llvm: build with BUILD_SHARED_LIBS to reduce output size
Date: Wed, 18 Mar 2026 20:51:40 +0000
Message-ID: <500596.c4085504512@nixpkgs.nixlore.dev>
In-Reply-To: <500596@nixpkgs.nixlore.dev>
References: <500596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500596#issuecomment-4085504512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.keras` (tests segfault).
Can you have a quick look into it @LunNova please?

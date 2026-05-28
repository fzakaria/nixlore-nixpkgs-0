From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Thu, 28 May 2026 16:35:58 +0000
Message-ID: <524173.c4566213126@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4566213126
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `export DYLD_FALLBACK_LIBRARY_PATH=${lib.makeLibraryPath [ onnxruntime ]}` shouldn't be needed any more.

Indeed, good catch! I removed it.



> Should we vendor the patches or wait for the next colmap release?

I'll vendor them for now, as it fixes the package build. As soon as the next release if available, we'll ditch them.

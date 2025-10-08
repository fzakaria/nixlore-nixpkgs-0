From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: fix cmake4 compatibility
Date: Wed, 08 Oct 2025 15:05:45 +0000
Message-ID: <449828.c3382010393@nixpkgs.nixlore.dev>
In-Reply-To: <449828@nixpkgs.nixlore.dev>
References: <449828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449828#issuecomment-3382010393
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch applied here fixes the subpackages, that are configured independently. Our "vendored" patch is needed either way.

Yes, the patch is required. OpenMolcas builds two subprojects of external code in place and one can not propagate all top level CMake flags to the subprojects. The patch is required anyway to fix the subprojects BLAS+LAPACK detection and now in addition also to fix CMake.

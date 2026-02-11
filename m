From: "cryptk" <cryptk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Wed, 11 Feb 2026 18:31:43 +0000
Message-ID: <489098.c3886198556@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098#issuecomment-3886198556
X-GitHub-Login: cryptk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building ROCm 7.1.1 with these patches for gfx908 and gfx1151 (only including gfx908 because composable_kernel reports as broken if there aren't any gfx9 targets and the build refuses to run).

I'll let you know how it goes, build should be complete pretty soon.

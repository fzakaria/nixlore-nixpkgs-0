From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Mon, 16 Feb 2026 05:48:58 +0000
Message-ID: <456839.c3906574172@nixpkgs.nixlore.dev>
In-Reply-To: <456839@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#issuecomment-3906574172
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/eb28250d-e0de-407b-bc28-9fa512cc9507

Rebased on master for Mesa 26.0.0, dropped `fetchpatch`es of now-shipped fixes.

With the idea from https://github.com/NixOS/nixpkgs/issues/473862#issuecomment-3872075407, `pkgsCross.ppc64-elfv1.mesa` builds.

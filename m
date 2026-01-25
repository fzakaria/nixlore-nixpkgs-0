From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_6.4.3_=E2=86=92_7.1.1?=
Date: Sun, 25 Jan 2026 17:06:36 +0000
Message-ID: <462424.c3796964090@nixpkgs.nixlore.dev>
In-Reply-To: <462424@nixpkgs.nixlore.dev>
References: <462424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462424#issuecomment-3796964090
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't typically backport bumps with breaking changes, and ROCm 7 had multiple significant ones.

> The main breaking changes in ROCm 7.x were changes to hipblas APIs and removing the `__AMDGCN_WAVEFRONT_SIZE__` macro.
> 
> Anything broken on 25.11 will have to be addressed separately, since backporting a major version bump of the ROCm package set isn't feasible. Please raise an issue and ping me and I can take a look there.
> 
> _Originally posted by @LunNova in https://github.com/NixOS/nixpkgs/issues/469378#issuecomment-3766007051_

I recommend using the specific packages for which you need gfx1150 support from an unstable input / unstable channel.

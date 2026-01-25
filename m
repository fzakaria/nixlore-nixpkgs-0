From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-modules: use clr.localGpuTargets everywhere
Date: Sun, 25 Jan 2026 16:54:39 +0000
Message-ID: <482549.c3796944568@nixpkgs.nixlore.dev>
In-Reply-To: <482549@nixpkgs.nixlore.dev>
References: <482549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482549#issuecomment-3796944568
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firing off a review with `-procmPackages.gfx{908,90a,942,1030,1100,1150}.{miopen,hipblas,hipsolver,hipcub,hipfft,hiprand,hipsparse,mivisionx,rocalution,rocprim,rocthrust,rocwmma,rpp}` to try to catch breakage.

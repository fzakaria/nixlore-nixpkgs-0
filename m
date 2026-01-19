From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 19 Jan 2026 01:14:51 +0000
Message-ID: <469378.c3766007051@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3766007051
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main breaking changes in ROCm 7.x were changes to hipblas APIs and removing the `__AMDGCN_WAVEFRONT_SIZE__` macro.

Anything broken on 25.11 will have to be addressed separately, since backporting a major version bump of the ROCm package set isn't feasible. Please raise an issue and ping me and I can take a look there.

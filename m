From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: riscv bootstrap
Date: Fri, 02 Oct 2026 21:32:47 +0000
Message-ID: <569501.c5961812812@nixpkgs.nixlore.dev>
In-Reply-To: <569501@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501#issuecomment-5961812812
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the stage0 VMR and tested SDK 10.0.112 on native RISC-V. The final VMR build stopped under QEMU during NuGet initialisation with `pthread_mutex_init(...) == ENOTSUP`. The same SDK command succeeds on hardware, but I haven't completed the full native VMR build.

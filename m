From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages: 7.0.2 -> 7.1.1
Date: Tue, 20 Jan 2026 00:36:09 +0000
Message-ID: <481349.c3770549197@nixpkgs.nixlore.dev>
In-Reply-To: <481349@nixpkgs.nixlore.dev>
References: <481349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481349#issuecomment-3770549197
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty surprised how well this bump is going, successfully built everything already.  
Ready for review except for missing ISA compat patches in clr!

RCCL link time has gotten worse; it's [taking hours](https://github.com/ROCm/TheRock/issues/2130) and using >64G of RAM :c

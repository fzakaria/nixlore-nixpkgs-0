From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: use same LLVM version for bootstrap and override
Date: Thu, 18 Sep 2025 17:07:21 +0000
Message-ID: <443943.c3308602940@nixpkgs.nixlore.dev>
In-Reply-To: <443943@nixpkgs.nixlore.dev>
References: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943#issuecomment-3308602940
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. If we keep LTO on in the ROCm toolchain I'll try to make it a proper two stage bootstrap after the llvmPackages scope improvements land.

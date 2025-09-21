From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:57:01 +0000
Message-ID: <445014.c3316288214@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316288214
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there some specific requirements for RoCm builders?

:sweat_smile: only as a hack due to rebuild times making it very hard to maintain the package set

https://github.com/NixOS/nixpkgs/blob/5aba864ed701d0a71d0d9d1bb1a16a3875ab95af/pkgs/development/rocm-modules/6/llvm/default.nix#L230-L238

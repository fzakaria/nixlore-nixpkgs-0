From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: plan interface changes for per-ISA runtime binding (kpack) support
Date: Fri, 17 Jul 2026 03:32:45 +0000
Message-ID: <486613.c4998712255@nixpkgs.nixlore.dev>
In-Reply-To: <486613@nixpkgs.nixlore.dev>
References: <486613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486613#issuecomment-4998712255
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm slightly confused what's the state of kpack support in ROCm 7.14. ROCm/kpack last tag is v7.12 and back in March~~ Looks like upstream kpack development now happens in https://github.com/ROCm/rocm-systems/tree/develop/shared/kpack, might be worth updating the URL in the issue description. This looks much more dependable to me, at least in terms of commit frequency.

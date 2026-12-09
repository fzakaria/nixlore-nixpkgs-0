From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: plan interface changes for per-ISA runtime binding (kpack) support
Date: Wed, 09 Dec 2026 04:25:36 +0000
Message-ID: <486613.c7540300421@nixpkgs.nixlore.dev>
In-Reply-To: <486613@nixpkgs.nixlore.dev>
References: <486613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486613#issuecomment-7540300421
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the rock has at least partial support for kpack builds in place. https://github.com/ROCm/TheRock/blob/162ba07f2c3024e0558d6d05872f7e91a1b76584/core/CMakeLists.txt#L342 

Might be able to build the relevant packages using similar approach to `composable_kernel` where the parts builds are the kpack build outputs.

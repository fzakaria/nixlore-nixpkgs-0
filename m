From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] rocmPackages.llvm.{llvm,compiler-rt-libc}: fix build on current staging-next
Date: Mon, 19 Jan 2026 15:11:04 +0000
Message-ID: <481503.c3768800423@nixpkgs.nixlore.dev>
In-Reply-To: <481503@nixpkgs.nixlore.dev>
References: <481503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481503#issuecomment-3768800423
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking how we got the already applied patch:

1. Patch introduced in 32ca2e4b89659258871170954208d60b327d8dac, was needed, hadn't hit master
2. fc1f8110e84b7a874826eee147170aee85082390 bumped ROCm to 7 in master which includes this patch
3. e0e84bb8fc70921ceed07da14af26641c7f13f81 merged that into staging-next and the combination is invalid

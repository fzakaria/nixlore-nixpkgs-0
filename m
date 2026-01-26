From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Mon, 26 Jan 2026 15:44:01 +0000
Message-ID: <470035.c3800279158@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-3800279158
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should really be something like llvmPackages or rocmPackages. This is just an ad-hoc package without the modularity and overriding of the llvm package sets. I would highly recommend to look at the rocmPackages and basically copy how they did it. It's especially weird how you just copied the clang-tools wrapper, as now it will not stay in-sync with the normal clang-tools wrapper.

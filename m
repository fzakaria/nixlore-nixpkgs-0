From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: use same LLVM version for bootstrap and override
Date: Thu, 18 Sep 2025 16:45:55 +0000
Message-ID: <443943.c3308509968@nixpkgs.nixlore.dev>
In-Reply-To: <443943@nixpkgs.nixlore.dev>
References: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943#issuecomment-3308509968
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a thing where we’re expecting output from the Nixpkgs LLVM version to be compatible with the ROCm LLVM, right? Is there a way we can avoid that coupling, by using the ROCm LLVM for things that need to be compatible with the ROCm LLVM? It’s not totally clear to me where the mismatch is coming from here.

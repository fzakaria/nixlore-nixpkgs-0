From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch2_3: fix pkgsLLVM checkPhase
Date: Tue, 04 Nov 2025 19:49:42 +0000
Message-ID: <458566.c3487773751@nixpkgs.nixlore.dev>
In-Reply-To: <458566@nixpkgs.nixlore.dev>
References: <458566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458566#issuecomment-3487773751
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo we should just apply this to `staging-next`, its zero rebuilds outside non-darwin LLVM packages (and was broken there before, so no builds would be discarded). I don't see why we'd need to wait for an entirely new staging cycle for this.

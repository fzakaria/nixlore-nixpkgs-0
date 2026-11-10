From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tantivy-go: fix build with system libs
Date: Tue, 10 Nov 2026 07:18:40 +0000
Message-ID: <584296.r5838088978@nixpkgs.nixlore.dev>
In-Reply-To: <584296@nixpkgs.nixlore.dev>
References: <584296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584296#pullrequestreview-5838088978
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything except anytype-cli builds. `anytype-cli` is already broken on master and is being updated and fixed in a separate PR (https://github.com/NixOS/nixpkgs/pull/584013), and should be fixed and merged after this.

nxipkgs-review-gha logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42767648189. Cannot build on aarch64-linux, as it suddenly starts compiling Electron. Other architectures build.

Reviewed-by: Adda0 <Adda0@users.noreply.github.com>

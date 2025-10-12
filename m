From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: try all manifests until one succeeds, zed-editor: 0.204.5 -> 0.206.7
Date: Sun, 12 Oct 2025 09:22:13 +0000
Message-ID: <449845.c3394097939@nixpkgs.nixlore.dev>
In-Reply-To: <449845@nixpkgs.nixlore.dev>
References: <449845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449845#issuecomment-3394097939
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the problematic crate in `depsExtraArgs.postBuild` is the correct solution as pointed out by @TomaSajt, thank you! No staging PR necessary. 🎊

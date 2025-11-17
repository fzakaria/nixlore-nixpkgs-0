From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.45 -> 1.0.78
Date: Mon, 17 Nov 2025 16:38:38 +0000
Message-ID: <462588.c3542839670@nixpkgs.nixlore.dev>
In-Reply-To: <462588@nixpkgs.nixlore.dev>
References: <462588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462588#issuecomment-3542839670
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. Did you test the binary? On `aarch64-darwin` the resulting binary is just empty (issue with bun v1.3.2 -> https://github.com/oven-sh/bun/issues/24645). I did start with an overhaul of the derivation in #460710 but did not yet submit it for review because of the previously mentioned issue. The overhaul also addresses the issue with the platform-specific hashes.

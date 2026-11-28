From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: strip llvm sections to satisfy newer go linker
Date: Sat, 28 Nov 2026 15:07:19 +0000
Message-ID: <594545.c7241216809@nixpkgs.nixlore.dev>
In-Reply-To: <594545@nixpkgs.nixlore.dev>
References: <594545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594545#issuecomment-7241216809
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure either, but I don't want us to ship 26.11 with broken anytype. Upstream considers it a regression (https://github.com/golang/go/issues/83126), so once nixpkgs bumps go to a version containing the fix we can remove it.

Maybe we can gate it with a version check (like https://jezenthomas.com/2026/07/nix-overrides-that-expire-themselves/) so that it throws an eval warning later?

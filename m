From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Fri, 04 Dec 2026 01:45:42 +0000
Message-ID: <596902.c7398196770@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#issuecomment-7398196770
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated so end users can provide a custom rust toolchain and override the pinned Kani version. This way nixpkgs gains Kani using stable Rust but the same derivation can be used for nightly toolchains as well.

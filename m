From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] electron_42: init at 42.1.0, electron_{39,40,41}: updates
Date: Sat, 16 May 2026 12:08:29 +0000
Message-ID: <517263.c4466800819@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263#issuecomment-4466800819
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great job on figuring out missing-hashes.

Btw the culprit dependency that needs pre-built per-platform binaries is a package that uses Rust's napi crate to make `.node` native modules.
I can understand that having it be prebuilt takes a lot of weight off the user's shoulder, but still...

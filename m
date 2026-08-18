From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.generic-builder: support GHC's wasm interpreter
Date: Tue, 18 Aug 2026 22:17:01 +0000
Message-ID: <553410.c5334744227@nixpkgs.nixlore.dev>
In-Reply-To: <553410@nixpkgs.nixlore.dev>
References: <553410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553410#issuecomment-5334744227
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all seems plausible to me (I think I even disabled a previous incarnation of `needsExternalInterpreterSetup` for wasm) but in the absence of a way to test wasm builds it's more of an educated guess than anything else.
See also #225000

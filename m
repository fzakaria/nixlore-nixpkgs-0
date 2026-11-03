From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.1 -> 7.2
Date: Tue, 03 Nov 2026 10:03:00 +0000
Message-ID: <579415.c6600674255@nixpkgs.nixlore.dev>
In-Reply-To: <579415@nixpkgs.nixlore.dev>
References: <579415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579415#issuecomment-6600674255
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can file those upstream if that is useful.

Yeah that would be great!

This PR sounds good to go then!

The llvmspirv binary vs library thing is not super urgent, as long as it works with the binary code path that's fine for now. Personally I would somewhat prefer the library variant, but that makes sense to do in a separate PR where either PoCL or the nixpkgs default LLVM is bumped to a supported version.

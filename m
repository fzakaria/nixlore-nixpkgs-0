From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigfetch: init at 0.23.0
Date: Mon, 06 Oct 2025 16:33:02 +0000
Message-ID: <448939.c3372696681@nixpkgs.nixlore.dev>
In-Reply-To: <448939@nixpkgs.nixlore.dev>
References: <448939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448939#issuecomment-3372696681
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heisfer those are still part of macOS, my hunch is that the zig hook is not propagating the `apple-sdk` correctly for `aarch64-darwin`

Can you try adding `apple-sdk` to `buildInputs` if `stdenv.hostPlatform.isDarwin` is true?

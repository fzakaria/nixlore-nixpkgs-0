From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: 0.6.8 -> 0.10.0
Date: Thu, 10 Dec 2026 21:02:12 +0000
Message-ID: <599993.c7600336407@nixpkgs.nixlore.dev>
In-Reply-To: <599993@nixpkgs.nixlore.dev>
References: <599993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599993#issuecomment-7600336407
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated with the binaryBytecode provenance thank you, just wasn't sure if there was any precedence when it came to shader binaries but does make sense from a transparency POV.
I was aware of the RUSTC_BOOTSTRAP but to the best of my knowledge (after a few tries with it) that doesn't seem to support rustc nightly internals that rust-gpu needs for it's compilation target.
If it is preferable for nixpkgs I could compile the shaders to wgsl then it is technically I suppose source code not a binary blob? Not sure what difference that makes from a security or transparency POV.

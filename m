From: "CodeCorrupt" <CodeCorrupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chainctl: 0.2.416 -> 0.2.423
Date: Wed, 09 Dec 2026 21:20:20 +0000
Message-ID: <599540.r6269449824@nixpkgs.nixlore.dev>
In-Reply-To: <599540@nixpkgs.nixlore.dev>
References: <599540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599540#pullrequestreview-6269449824
X-GitHub-Login: CodeCorrupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux:

- Built chainctl 0.2.423 with nix-build -A chainctl.
- chainctl version reports 0.2.423.
- docker-credential-cgr symlink runs (list exits 0).
- bash, zsh and fish completions are installed.
- x86_64-linux source hash matches the upstream binary.

Not tested: aarch64-linux and darwin builds.

Reviewed-by: CodeCorrupt <CodeCorrupt@users.noreply.github.com>

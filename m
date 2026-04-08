From: "puneetmatharu" <puneetmatharu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmakefmt: init at 0.3.0
Date: Wed, 08 Apr 2026 17:56:34 +0000
Message-ID: <507994.c4208349759@nixpkgs.nixlore.dev>
In-Reply-To: <507994@nixpkgs.nixlore.dev>
References: <507994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507994#issuecomment-4208349759
X-GitHub-Login: puneetmatharu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I understand the concern about early-stage projects...

Some context on the user base: `cmakefmt` is a drop-in replacement for `cmake-format`, which has ~1.3k stars and is widely used in CMake projects.

`cmake-format` is already in `nixpkgs`. `cmakefmt` addresses real limitations of that tool (it's faster, written in Rust, actively maintained, and supports the same config format with full conversion). 

`cmakefmt` is already distributed through `crates.io`, `Homebrew`, the VS Code Marketplace, and has a pending `winget` submission. A `nixpkgs` user specifically requested `conda-forge` packaging in our discussions, and `treefmt-nix` integration is a natural next step once the package is in `nixpkgs`.

I'm committed to maintaining the package long-term. Happy to address any other concerns you might have.

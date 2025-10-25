From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 07:02:23 +0000
Message-ID: <452315.r3379707293@nixpkgs.nixlore.dev>
In-Reply-To: <452315@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#pullrequestreview-3379707293
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good work abstracting the creation of derivations for each font variant.

I have added some comments relating to the following points:
- `overrideAttrs` should not be used in upstream `nixpkgs`.
- Maintaining the same behaviour that the package had before, namely:
  - Keeping the `woff` output.
  - Installing the `static`, `variable`, `frozen` and `nerdfont` variants by default when `monaspace` is installed.

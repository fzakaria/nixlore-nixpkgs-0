From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Wed, 04 Nov 2026 16:48:31 +0000
Message-ID: <569250.rc4470479098@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4367244481@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4367244481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4470479098
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/uefi.nix b/nixos/tests/limine/uefi.nix

Done in `009a9b0941ad`. The original UEFI smoke test is restored unchanged, and the regression coverage is now in stable-entry.nix, registered as nixosTests.limine.stableEntry.

All eight Limine tests passed locally against the updated master, including Secure Boot and the expanded stable-entry test. The PR has also been consolidated into one commit.

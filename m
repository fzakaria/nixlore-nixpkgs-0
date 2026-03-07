From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: fix and re-enable broken aarch64 tests
Date: Sat, 07 Mar 2026 05:25:30 +0000
Message-ID: <497449.c4015627477@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449#issuecomment-4015627477
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also fix `nixosTests.initrd-secrets-changing` and `nixosTests.pulseaudio` (https://github.com/NixOS/nixpkgs/pull/495326).

Unfortunately, I have no idea how to run cross-architecture tests locally so I'll leave this as a draft until I can confirm that it actually works.

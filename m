From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Thu, 08 Oct 2026 15:19:48 +0000
Message-ID: <565558.rc4220823800@nixpkgs.nixlore.dev>
In-Reply-To: <565558.rc4197340829@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.rc4197340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4220823800
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix

No particular reason not to use `installCheckFlags`. Will do that as well as add comments to why each test fails.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: let c2hs use GNU17 standard with gcc 15
Date: Wed, 11 Mar 2026 22:38:51 +0000
Message-ID: <498799.c4042687800@nixpkgs.nixlore.dev>
In-Reply-To: <498799@nixpkgs.nixlore.dev>
References: <498799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498799#issuecomment-4042687800
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course on the day I implement this change, there's movement on language-c (https://github.com/visq/language-c/commit/8f8481162a4a32b2c642d654bb3f5b31acf4da4e) though it does not support `[nodiscard]` yet which we need for one of the 6 affected packages.

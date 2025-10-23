From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:23:29 +0000
Message-ID: <452306.r3371298004@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#pullrequestreview-3371298004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a matter of limited review capacity on the LLVM team. I’m interested in this work, though, as I’d like to use it by default on Darwin instead of GFortran if possible.

Rebuilds are fine – we rebuild the world every few weeks – but this should target `staging` as a result. You’ll need to rebase, as there are changes on `staging` relating to the C++ include stuff. (I’d suggest waiting a couple of days for https://github.com/NixOS/nixpkgs/pull/445668, which will cause conflicts in `pkgs/development/compilers/llvm/common/default.nix` anyway.)

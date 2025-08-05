From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Tue, 05 Aug 2025 16:25:32 +0000
Message-ID: <428896.c3155815182@nixpkgs.nixlore.dev>
In-Reply-To: <428896@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#issuecomment-3155815182
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't run `nix-locate` atm, but Portage File List [told me](https://www.portagefilelist.de/?fs=emmintrin.h#panchor) that this header is in GCC and Clang. Maybe adding `stdenv.cc.cc` to `buildInputs` will help?

edit: nope, it didn't
- https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16755430705/job/47436719297
- https://github.com/acid-bong/nixpkgs/commit/638e470a1cddc61c2d3b4a13de9b71a8e20f7517

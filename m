From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.3.0 -> 1.4.0
Date: Sat, 27 Sep 2025 19:35:25 +0000
Message-ID: <437755.c3341997781@nixpkgs.nixlore.dev>
In-Reply-To: <437755@nixpkgs.nixlore.dev>
References: <437755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437755#issuecomment-3341997781
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one doesn’t release soon, the next release might not be for a bit.

https://github.com/KhronosGroup/MoltenVK/issues/1664#issuecomment-3341912460

> BTW...Mesa KosmicKrisp now fully passes Vulkan 1.3 CTS, and is expected to be released as part of the Vulkan SDK in December. MoltenVK will also continue to be distributed as part of the Vulkan SDK.

The plan for nixpkgs is to make KosmicKrisp the default with a mechanism in nix-darwin to switch your implementation (à la Linux and GPU drivers). Only packages that strictly require MoltenVK (such as Wine) will continue using it by default (until they’re fixed).

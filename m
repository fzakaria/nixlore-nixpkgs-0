From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.galene: fix stream test
Date: Thu, 05 Nov 2026 09:27:17 +0000
Message-ID: <583513.rc4478691888@nixpkgs.nixlore.dev>
In-Reply-To: <583513.rc4478525720@nixpkgs.nixlore.dev>
References: <583513@nixpkgs.nixlore.dev> <583513.rc4478525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583513#discussion_r4478691888
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix

Although curiously, the `findTests` function [removes `recurseForDerivations`](https://github.com/NixOS/nixpkgs/blob/3bc369e9822d20cf8ae5ce81d642cde7ab912a2b/nixos/tests/all-tests.nix#L165-L166) ... so I guess it's not needed?

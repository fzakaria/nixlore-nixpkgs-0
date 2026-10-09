From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Fri, 09 Oct 2026 12:33:03 +0000
Message-ID: <571498.rc4230121703@nixpkgs.nixlore.dev>
In-Reply-To: <571498.rc4217406158@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev> <571498.rc4217406158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498#discussion_r4230121703
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix

I cleaned up your changes a bit and created a upstream PR to avoid needing the package.json in $out.

https://elbforge.org/nuschtos/nuschtpkgs/commit/27c465a31b2938b2080eb33e25fa165d840d5cd1.patch

https://github.com/typescript-language-server/typescript-language-server/pull/1142

feel free to amend my patch into yours

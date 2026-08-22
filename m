From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Sat, 22 Aug 2026 19:52:11 +0000
Message-ID: <547157.rc3836876000@nixpkgs.nixlore.dev>
In-Reply-To: <547157.patch.7acd7b2835e0@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev> <547157.patch.7acd7b2835e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#discussion_r3836876000
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix

Most of these I think should be referenced via `finalAttrs` since they are passed down to the derivation.

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] courier-prime: fix version, switch to finalAttrs, use fetchFromGitHub
Date: Tue, 28 Jul 2026 08:20:06 +0000
Message-ID: <546504.rc3663940709@nixpkgs.nixlore.dev>
In-Reply-To: <546504.patch.421077cca8b5@nixpkgs.nixlore.dev>
References: <546504@nixpkgs.nixlore.dev> <546504.patch.421077cca8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546504#discussion_r3663940709
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/courier-prime/package.nix b/pkgs/by-name/co/courier-prime/package.nix

This could benefit from `installFonts` hook!

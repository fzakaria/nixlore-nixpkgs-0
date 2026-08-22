From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchRepoProject: enble strictDeps, enable structuredAttrs
Date: Sat, 22 Aug 2026 10:41:08 +0000
Message-ID: <552754.rc3835826314@nixpkgs.nixlore.dev>
In-Reply-To: <552754.patch.3d83b9c80cde@nixpkgs.nixlore.dev>
References: <552754@nixpkgs.nixlore.dev> <552754.patch.3d83b9c80cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552754#discussion_r3835826314
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix

With `__structuredAttrs` this could probably be something more like `${local_manifests[@]}`. Same holds for `repoInitFlags`, but since this is not used in `nixpkgs` I don't know how to test this.

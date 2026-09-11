From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Fri, 11 Sep 2026 14:13:07 +0000
Message-ID: <561555.rc3989990282@nixpkgs.nixlore.dev>
In-Reply-To: <561555.patch.d0c51a55b92d@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev> <561555.patch.d0c51a55b92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#discussion_r3989990282
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix

Replacing this with
      "-tags=testing,no_ui"
solves the issue with the new failing tests. It is also how upstream is using it in their Makefile since commit https://github.com/henrygd/beszel/commit/8450b40e0c13a796807d47e1d73eadd51bfe6e3d

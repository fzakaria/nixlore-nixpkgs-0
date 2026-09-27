From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fribidi: 1.0.16 -> 1.0.17, modernize, adopt
Date: Sun, 27 Sep 2026 08:20:31 +0000
Message-ID: <567373.rc4114630777@nixpkgs.nixlore.dev>
In-Reply-To: <567373.patch.48ba5d38f2ae@nixpkgs.nixlore.dev>
References: <567373@nixpkgs.nixlore.dev> <567373.patch.48ba5d38f2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567373#discussion_r4114630777
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix

Does anyone know if we really need to add cc to `depsBuildBuild`? Seems odd.

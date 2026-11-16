From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.22.0 -> 1.23.2
Date: Mon, 16 Nov 2026 00:07:00 +0000
Message-ID: <588811.rc4580867263@nixpkgs.nixlore.dev>
In-Reply-To: <588811.patch.c424ced79de0@nixpkgs.nixlore.dev>
References: <588811@nixpkgs.nixlore.dev> <588811.patch.c424ced79de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588811#discussion_r4580867263
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix

i believe you can delete this patch now (i wrote it), they included a slightly different version upstream. should be able to confirm just be building with gcc 16 and seeing if it works.

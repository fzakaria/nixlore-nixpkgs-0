From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 3.3 -> 3.4
Date: Fri, 28 Aug 2026 07:11:16 +0000
Message-ID: <556896.rc3878625204@nixpkgs.nixlore.dev>
In-Reply-To: <556896.r5048626540@nixpkgs.nixlore.dev>
References: <556896@nixpkgs.nixlore.dev> <556896.r5048626540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556896#discussion_r3878625204
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix

We can remove `gitMinimal` now, so the whole `nativeCheckInputs` is obsolete

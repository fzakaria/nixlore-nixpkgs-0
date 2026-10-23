From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201310w: keep the resource file name relative in the PPD
Date: Fri, 23 Oct 2026 03:37:04 +0000
Message-ID: <568735.rc4355840539@nixpkgs.nixlore.dev>
In-Reply-To: <568735.patch.7f1ce114e5c3@nixpkgs.nixlore.dev>
References: <568735@nixpkgs.nixlore.dev> <568735.patch.7f1ce114e5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735#discussion_r4355840539
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix

since there is no need in version interpolation anymore, we can remove fixed point usage. just remove `(finalAttrs: ` piece

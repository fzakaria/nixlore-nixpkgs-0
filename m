From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Thu, 06 Aug 2026 17:24:06 +0000
Message-ID: <532540.rc3730782546@nixpkgs.nixlore.dev>
In-Reply-To: <532540.rc3698671206@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.rc3698671206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3730782546
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix

> I don't think the manual cd + run will work because the token is written owned by root (or into root's ~/.cli-proxy-api). The daemon is running as cliproxyapi, so it won't be able to read that.

It is written with permissions 644, so by default anyone can read but not write

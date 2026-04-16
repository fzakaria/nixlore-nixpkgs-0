From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Thu, 16 Apr 2026 01:59:45 +0000
Message-ID: <509652.rc3090355571@nixpkgs.nixlore.dev>
In-Reply-To: <509652.patch.35ee7c6c641b@nixpkgs.nixlore.dev>
References: <509652@nixpkgs.nixlore.dev> <509652.patch.35ee7c6c641b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652#discussion_r3090355571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imagemagick_light/package.nix b/pkgs/by-name/im/imagemagick_light/package.nix

This shows why using `by-name` isn't viable for this use case yet. It breaks `overrideAttrs` unless all args are copied.

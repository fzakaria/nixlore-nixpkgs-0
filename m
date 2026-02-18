From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openspec: init at 1.1.1
Date: Wed, 18 Feb 2026 06:00:29 +0000
Message-ID: <491554.rc2820512647@nixpkgs.nixlore.dev>
In-Reply-To: <491554.patch.6299ba559680@nixpkgs.nixlore.dev>
References: <491554@nixpkgs.nixlore.dev> <491554.patch.6299ba559680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491554#discussion_r2820512647
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix

its a bit redundant to use both finalAttrs and a let in block. I'd pick one or the other.

From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdocker: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 19:49:44 +0000
Message-ID: <552766.rc3816226923@nixpkgs.nixlore.dev>
In-Reply-To: <552766.patch.32d78c2329de@nixpkgs.nixlore.dev>
References: <552766@nixpkgs.nixlore.dev> <552766.patch.32d78c2329de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552766#discussion_r3816226923
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix

Wouldn't this be broken by `__structuredAttrs`?

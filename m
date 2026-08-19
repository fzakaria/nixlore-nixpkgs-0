From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 19:50:12 +0000
Message-ID: <552767.rc3816229970@nixpkgs.nixlore.dev>
In-Reply-To: <552767.patch.613b61d5820e@nixpkgs.nixlore.dev>
References: <552767@nixpkgs.nixlore.dev> <552767.patch.613b61d5820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552767#discussion_r3816229970
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix

Wouldn't this be broken by `__structuredAttrs`?

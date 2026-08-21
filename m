From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 10:06:41 +0000
Message-ID: <552767.rc3829345129@nixpkgs.nixlore.dev>
In-Reply-To: <552767.rc3816229970@nixpkgs.nixlore.dev>
References: <552767@nixpkgs.nixlore.dev> <552767.rc3816229970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552767#discussion_r3829345129
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix

Wouldn't expect so, the inherited variables are only used by the builder script directly, not by any subprocess, so they don't need to be exported.

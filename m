From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Tue, 16 Sep 2025 10:23:14 +0000
Message-ID: <435249.c3297494101@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3297494101
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @wegank I don't mean to rush you, but could you please have a look at my review replies?

---

> - `common/184 openmp`:
>   skipped - I don't know enough about this library to know how to fix it, if that's even desired.

I noticed that Meson includes it for the LLVM stdenv: https://github.com/NixOS/nixpkgs/blob/c23193b943c6c689d70ee98ce3128239ed9e32d1/pkgs/by-name/me/meson/package.nix#L102-L107
so it might make sense to include it here as well.

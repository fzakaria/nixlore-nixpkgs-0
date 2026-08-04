From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-graphviz: 0.2.1 -> 0.3.1
Date: Tue, 04 Aug 2026 12:02:30 +0000
Message-ID: <548379.rc3712196278@nixpkgs.nixlore.dev>
In-Reply-To: <548379.rc3712109203@nixpkgs.nixlore.dev>
References: <548379@nixpkgs.nixlore.dev> <548379.rc3712109203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548379#discussion_r3712196278
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-graphviz/package.nix b/pkgs/by-name/md/mdbook-graphviz/package.nix

It was originally added from this commit https://github.com/NixOS/nixpkgs/commit/d42f4d5f45d0da88832818a06d9123942381c7d5 warning that the `tag` has been altered before.
@matthiasbeyer  @lovesegfault, apologies for the mention since you two are the maintainers. Do we want to refactor to use `tag ="v${finalAttrs.version}";` instead ?

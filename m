From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add zstd flavored nixexprs tarballs
Date: Thu, 25 Jun 2026 19:20:19 +0000
Message-ID: <535272.rc3477063174@nixpkgs.nixlore.dev>
In-Reply-To: <535272.rc3475720728@nixpkgs.nixlore.dev>
References: <535272@nixpkgs.nixlore.dev> <535272.rc3475720728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535272#discussion_r3477063174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -4,7 +4,7 @@
> 
> -- Create the first release note entry in this section!
> +- The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs 26.11 after 2027-06-30. Migrate to the {file}`nixexprs.tar.zst` tarball instead.

I'm in contact with developers from lix/nix. 

I'll push the deprecation back, so we'll have two full releases (1.5y from now).

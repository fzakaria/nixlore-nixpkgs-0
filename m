From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add zstd flavored nixexprs tarballs
Date: Thu, 25 Jun 2026 15:46:12 +0000
Message-ID: <535272.rc3475720728@nixpkgs.nixlore.dev>
In-Reply-To: <535272.patch.6026336a3976@nixpkgs.nixlore.dev>
References: <535272@nixpkgs.nixlore.dev> <535272.patch.6026336a3976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535272#discussion_r3475720728
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -4,7 +4,7 @@
> 
> -- Create the first release note entry in this section!
> +- The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs 26.11 after 2027-06-30. Migrate to the {file}`nixexprs.tar.zst` tarball instead.

No, `nixexprs.tar.xz` is hardcoded in CppNix and Lix:

https://github.com/NixOS/nix/blob/2.34.7/src/nix/nix-channel/nix-channel.cc#L161

https://github.com/NixOS/nix/blob/2.34.7/src/libexpr/eval-settings.cc#L117

https://git.lix.systems/lix-project/lix/src/tag/2.95.3/lix/legacy/nix-channel.cc#L153

https://git.lix.systems/lix-project/lix/src/tag/2.95.3/lix/libexpr/eval-settings.cc#L85

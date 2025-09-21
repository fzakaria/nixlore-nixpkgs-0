From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sun, 21 Sep 2025 16:49:09 +0000
Message-ID: <444693.rc2366305490@nixpkgs.nixlore.dev>
In-Reply-To: <444693.rc2366292090@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.rc2366292090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2366305490
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -138,6 +138,8 @@
>  
>  - The `no-broken-symlink` build hook now also fails builds whose output derivation contains links to $TMPDIR (typically /build, which contains the build directory).
>  
> +- `hardware.amdgpu.amdvlk` and the `amdvlk` package have been removed, as they have been deprecated by AMD. They suggest switching to RADV instead.

Good point, I'll remove the last sentence.

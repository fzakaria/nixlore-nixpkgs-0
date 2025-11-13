From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.9.0 -> 1.10.0
Date: Thu, 13 Nov 2025 06:06:34 +0000
Message-ID: <461152.rc2521709911@nixpkgs.nixlore.dev>
In-Reply-To: <461152.r3457675531@nixpkgs.nixlore.dev>
References: <461152@nixpkgs.nixlore.dev> <461152.r3457675531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461152#discussion_r2521709911
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -206,6 +206,8 @@
>  
>  - `inspircd` has been updated to the v4 release series. Please refer to the upstream documentation for [general information](https://docs.inspircd.org/4/overview/#v4-overview) and a list of [breaking changes](https://docs.inspircd.org/4/breaking-changes/).
>  
> +- `kanata` now requires karabiner-dk version 6.0+ or later. The package has been updated to use the new karabiner-dk package and the darwinDriver output stays at the version defined in the package.

At this time, if we treat this as a normal/real breaking change, it means
- 1.10.0 will not be included in nixos 25.11
- this release note entry should be moved to `rl-2605.section.md` (which will be created on 2025-11-23)

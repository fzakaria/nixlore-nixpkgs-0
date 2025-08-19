From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] chromium,electron: fix build with rust 1.89.0
Date: Tue, 19 Aug 2025 17:57:03 +0000
Message-ID: <434962.rc2285948768@nixpkgs.nixlore.dev>
In-Reply-To: <434962.patch.6a7b45f0f78f@nixpkgs.nixlore.dev>
References: <434962@nixpkgs.nixlore.dev> <434962.patch.6a7b45f0f78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434962#discussion_r2285948768
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -2,6 +2,7 @@
>    stdenv,
>    lib,
>    fetchpatch,
> +  fetchurl,

This addition is no longer needed since you force-pushed

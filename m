From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: 1.6.0 -> 1.12.0
Date: Tue, 05 Aug 2025 15:09:58 +0000
Message-ID: <431066.rc2254649476@nixpkgs.nixlore.dev>
In-Reply-To: <431066.patch.8fa36c604274@nixpkgs.nixlore.dev>
References: <431066@nixpkgs.nixlore.dev> <431066.patch.8fa36c604274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431066#discussion_r2254649476
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
> @@ -2,24 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> +  cmake,

Wild that this was added as an input 😲 Not an accident?

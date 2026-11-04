From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dux Suite: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 20:07:58 +0000
Message-ID: <583093.rc4472717285@nixpkgs.nixlore.dev>
In-Reply-To: <583093.patch.5eed31c5ef6c@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev> <583093.patch.5eed31c5ef6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093#discussion_r4472717285
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
> @@ -8,15 +8,15 @@
>  }:
>  buildGo127Module (finalAttrs: {

We could also change these to buildGoLatestModule, as I discussed in https://github.com/NixOS/nixpkgs/pull/576876#issuecomment-6343686566

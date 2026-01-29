From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: 0-unstable-2026-01-27 -> 0.1.0
Date: Thu, 29 Jan 2026 23:37:32 +0000
Message-ID: <485153.rc2743975904@nixpkgs.nixlore.dev>
In-Reply-To: <485153.rc2743938785@nixpkgs.nixlore.dev>
References: <485153@nixpkgs.nixlore.dev> <485153.rc2743938785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485153#discussion_r2743975904
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -44,10 +44,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
>    ];

Oh, I see how versionCheckHook works. It just searches the output for the version string, rather than trying to parse it. Seems reasonable to add it.

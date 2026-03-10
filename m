From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.statistics: 1.8.0 -> 1.8.2
Date: Tue, 10 Mar 2026 14:25:03 +0000
Message-ID: <498438.rc2912127852@nixpkgs.nixlore.dev>
In-Reply-To: <498438.rc2909738323@nixpkgs.nixlore.dev>
References: <498438@nixpkgs.nixlore.dev> <498438.rc2909738323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498438#discussion_r2912127852
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/datatypes/default.nix b/pkgs/development/octave-modules/datatypes/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  jack2,
> +  alsa-lib,
> +  rtmidi,
> +  pkg-config,
> +  autoreconfHook,

Ah. I forgot about those when I copied the file over last night. Whoopsies. Good catch. I will have to add nixd to my package manager and system setup.

From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 32.2.2 -> 33.0.3, update & fix plugins with OBS 33
Date: Wed, 25 Nov 2026 12:30:44 +0000
Message-ID: <591735.rc4694896548@nixpkgs.nixlore.dev>
In-Reply-To: <591735.rc4692830610@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev> <591735.rc4692830610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735#discussion_r4694896548
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -182,6 +178,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "--preset"
>      "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
>      "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"

Done, changed those. Much cleaner now, thanks. :)

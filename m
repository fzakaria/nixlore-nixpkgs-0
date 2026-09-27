From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Sun, 27 Sep 2026 13:10:53 +0000
Message-ID: <553394.rc4115471058@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4018943559@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4018943559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4115471058
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -31,13 +34,15 @@
> [...]
> -  src = fetchgit {
> -    url = "https://git.libcamera.org/libcamera/libcamera.git";
> -    rev = "v${version}";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "camera";
> +    repo = "libcamera";
> +    tag = "v${finalAttrs.version}";

They've changed that in the meantime, that site now also points to the freedesktop.org Gitlab instance

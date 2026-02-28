From: "LilaHummel" <LilaHummel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Sat, 28 Feb 2026 16:47:36 +0000
Message-ID: <494902.rc2867638215@nixpkgs.nixlore.dev>
In-Reply-To: <494902.rc2867336234@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.rc2867336234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2867638215
X-GitHub-Login: LilaHummel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "flac2mp3";
> +    tag = finalAttrs.version;
> +    hash = "sha256-mzZAlCMQYcKEkeJ0464zE1+F5KwA9IjvAbx6aZVCaxI=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/robinbowes/flac2mp3/pull/59.patch";

Fair.

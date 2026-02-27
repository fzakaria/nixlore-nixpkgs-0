From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Fri, 27 Feb 2026 19:27:56 +0000
Message-ID: <494902.rc2865860184@nixpkgs.nixlore.dev>
In-Reply-To: <494902.patch.81e08d58b388@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.patch.81e08d58b388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2865860184
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "flac2mp3";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "robinbowes";
> +    repo = "flac2mp3";
> +    tag = version;

```suggestion
    tag = finalPackage.version;
```

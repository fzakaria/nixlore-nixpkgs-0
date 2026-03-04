From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Wed, 04 Mar 2026 00:35:04 +0000
Message-ID: <456584.rc2881190868@nixpkgs.nixlore.dev>
In-Reply-To: <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev> <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#discussion_r2881190868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-media-player/package.nix b/pkgs/by-name/aw/aw-watcher-media-player/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "aw-watcher-media-player";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "2e3s";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

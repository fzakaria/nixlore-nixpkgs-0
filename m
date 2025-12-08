From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Mon, 08 Dec 2025 02:03:02 +0000
Message-ID: <465614.rc2596828571@nixpkgs.nixlore.dev>
In-Reply-To: <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev> <465614.patch.603994374b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#discussion_r2596828571
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri-taskbar/package.nix b/pkgs/by-name/ni/niri-taskbar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "niri-taskbar";
> +  version = "0.3.0+niri.25.08";
> +
> +  src = fetchFromGitHub {
> +    owner = "lawngnome";
> +    repo = "niri-taskbar";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
One more thing:
https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771

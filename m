From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: 0-unstable-2025-01-26 -> 0.3.1
Date: Wed, 08 Oct 2025 04:48:07 +0000
Message-ID: <449649.rc2412489405@nixpkgs.nixlore.dev>
In-Reply-To: <449649.patch.ac6ba99378a0@nixpkgs.nixlore.dev>
References: <449649@nixpkgs.nixlore.dev> <449649.patch.ac6ba99378a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449649#discussion_r2412489405
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
> @@ -3,31 +3,29 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.freedesktop.org";
>      owner = "mstoeckl";
>      repo = "windowtolayer";
> -    rev = "5ddb3a2834c834af4ec412bb2ba2c77431953d51";
> -    hash = "sha256-PzKx8lkWDJGVj1Azc/vfbSPYV7x5+ZnCGMAAK4o207Y=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

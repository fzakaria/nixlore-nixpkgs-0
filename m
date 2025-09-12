From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: 0-unstable-2025-07-30 -> 0-unstable-2025-08-14
Date: Fri, 12 Sep 2025 20:45:20 +0000
Message-ID: <442469.rc2345398831@nixpkgs.nixlore.dev>
In-Reply-To: <442469.patch.577de05653eb@nixpkgs.nixlore.dev>
References: <442469@nixpkgs.nixlore.dev> <442469.patch.577de05653eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442469#discussion_r2345398831
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -28,14 +28,14 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "wezterm";
> -  version = "0-unstable-2025-07-30";
> +  version = "0-unstable-2025-08-14";
>  
>    src = fetchFromGitHub {
>      owner = "wez";

seems to work fine, we could update the info though:

```suggestion
    owner = "wezterm";
```

also the homepage is https://wezterm.org/ now.

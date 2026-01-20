From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockmate: init at 0.1.0
Date: Tue, 20 Jan 2026 14:21:35 +0000
Message-ID: <481931.rc2708568120@nixpkgs.nixlore.dev>
In-Reply-To: <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
References: <481931@nixpkgs.nixlore.dev> <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481931#discussion_r2708568120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockmate/package.nix b/pkgs/by-name/do/dockmate/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule rec {
> +  pname = "dockmate";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "shubh-io";
> +    repo = "DockMate";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

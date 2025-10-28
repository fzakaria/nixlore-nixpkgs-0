From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprfreeze: init at 1.2.0
Date: Tue, 28 Oct 2025 23:57:04 +0000
Message-ID: <454367.rc2471384131@nixpkgs.nixlore.dev>
In-Reply-To: <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
References: <454367@nixpkgs.nixlore.dev> <454367.patch.86a92e49c4aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454367#discussion_r2471384131
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprfreeze/package.nix b/pkgs/by-name/hy/hyprfreeze/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "hyprfreeze";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Zerodya";
> +    repo = pname;

```suggestion
    repo = "hyprfreeze";
```
Usually this is hardcoded

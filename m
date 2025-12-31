From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.traittypes: 0.2.1-unstable-2020-07-17 -> 0.2.3
Date: Wed, 31 Dec 2025 15:58:07 +0000
Message-ID: <455268.rc2655587380@nixpkgs.nixlore.dev>
In-Reply-To: <455268.patch.3187112ed159@nixpkgs.nixlore.dev>
References: <455268@nixpkgs.nixlore.dev> <455268.patch.3187112ed159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455268#discussion_r2655587380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
> @@ -11,25 +10,18 @@
> [...]
> -  disabled = isPy27;
> -
>    src = fetchFromGitHub {
>      owner = "jupyter-widgets";
>      repo = "traittypes";
> -    rev = "af2ebeec9e58b73a12d4cf841bd506d6eadb8868";
> -    hash = "sha256-q7kt8b+yDHsWML/wCeND9PrZMVjemhzG7Ih1OtHbnTw=";
> +    rev = version;

```suggestion
    tag = version;
```

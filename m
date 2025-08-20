From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyebox: init at 1.1.4
Date: Wed, 20 Aug 2025 05:02:34 +0000
Message-ID: <435166.rc2286988013@nixpkgs.nixlore.dev>
In-Reply-To: <435166.patch.1aab4326935a@nixpkgs.nixlore.dev>
References: <435166@nixpkgs.nixlore.dev> <435166.patch.1aab4326935a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435166#discussion_r2286988013
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyebox/default.nix b/pkgs/development/python-modules/pyebox/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "pyebox";
> +  version = "1.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "titilambert";
> +    repo = "pyebox";
> +    tag = "1.1.4";

```suggestion
    tag = version;
```

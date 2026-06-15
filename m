From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evilginx2: init at 3.3.0
Date: Mon, 15 Jun 2026 03:51:20 +0000
Message-ID: <531851.rc3410919356@nixpkgs.nixlore.dev>
In-Reply-To: <531851.patch.a3b48b5c0c78@nixpkgs.nixlore.dev>
References: <531851@nixpkgs.nixlore.dev> <531851.patch.a3b48b5c0c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531851#discussion_r3410919356
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "kgretzky";
> +    repo = "evilginx2";
> +    rev = "v${version}";
> +    hash = "sha256-/UQgoT/AO3TpkV5VF5ybVdVSJHLwX2d9k5w579sWEUE=";
> +  };
> +

```suggestion
  __structuredAttrs = true;
```

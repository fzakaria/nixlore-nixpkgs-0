From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 18:47:02 +0000
Message-ID: <467688.rc2599748961@nixpkgs.nixlore.dev>
In-Reply-To: <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2599748961
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installShellFiles,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +let
> +  pname = "geode-cli";
> +  binName = "geode";

```suggestion
```
This can just be set directly, no need to put it in a `let`. Somewhat related: #277994

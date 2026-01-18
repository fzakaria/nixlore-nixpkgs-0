From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwq: init at 0.0.11
Date: Sun, 18 Jan 2026 15:36:52 +0000
Message-ID: <481315.rc2702510934@nixpkgs.nixlore.dev>
In-Reply-To: <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev> <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315#discussion_r2702510934
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-T9G/sbI7P2I2yXNdX95SIr7Mzx87Z5oaqZmb6Y3Fooc=";
> +  };
> +
> +  vendorHash = "sha256-c1vq9yETUYfY2BoXSEmRZj/Ceetu0NkIoVCM3wYy5iY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

suggestion (optional):

```suggestion
```

As far as I know, the latest recommended way is to use only `-s`.

`https://github.com/NixOS/nixpkgs/issues/346380`

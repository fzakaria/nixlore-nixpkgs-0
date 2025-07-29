From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] probe-rs-udev-rules: init at 1.0.0
Date: Tue, 29 Jul 2025 04:01:10 +0000
Message-ID: <429085.rc2238377834@nixpkgs.nixlore.dev>
In-Reply-To: <429085.patch.c906cca1238d@nixpkgs.nixlore.dev>
References: <429085@nixpkgs.nixlore.dev> <429085.patch.c906cca1238d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429085#discussion_r2238377834
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    udevCheckHook
> +  ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;

```suggestion
```
They'll get skipped anyway, since there's no Makefile nor `configure` in the source

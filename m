From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: init at 2.1.0
Date: Fri, 26 Sep 2025 11:07:18 +0000
Message-ID: <446268.rc2382017415@nixpkgs.nixlore.dev>
In-Reply-To: <446268.patch.0f3686ea4a33@nixpkgs.nixlore.dev>
References: <446268@nixpkgs.nixlore.dev> <446268.patch.0f3686ea4a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446268#discussion_r2382017415
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libxcrypt
> +    stdenv.cc.cc.lib

```suggestion
    (lib.getLib stdenv.cc.cc)
```

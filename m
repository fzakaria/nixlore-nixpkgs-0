From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maki: init at 0.6.5
Date: Sat, 19 Sep 2026 22:07:30 +0000
Message-ID: <562625.rc4054931787@nixpkgs.nixlore.dev>
In-Reply-To: <562625.patch.f0b9fb42ac4f@nixpkgs.nixlore.dev>
References: <562625@nixpkgs.nixlore.dev> <562625.patch.f0b9fb42ac4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562625#discussion_r4054931787
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    curl
> +    openssl
> +    zlib
> +  ]
> +  ++ lib.optionals stdenv.isLinux [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isLinux [
```

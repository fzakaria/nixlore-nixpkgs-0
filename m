From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 23:46:45 +0000
Message-ID: <589075.rc4593292975@nixpkgs.nixlore.dev>
In-Reply-To: <589075.patch.af0a86c11c1b@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev> <589075.patch.af0a86c11c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#discussion_r4593292975
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clice/package.nix b/pkgs/by-name/cl/clice/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    aarch64-linux = {
> +      url = "https://github.com/clice-io/clice/releases/download/v${version}/clice-${version}.aarch64-unknown-linux-gnu.tar.gz";
> +      hash = "sha256-t+ts5lr7nNxSKdrfGxpWFIXc2ykqBtaIV81gl3FvCLo=";
> +    };
> +    x86_64-darwin = {
> +      url = "https://github.com/clice-io/clice/releases/download/v${version}/clice-${version}.x86_64-apple-darwin.tar.gz";
> +      hash = "sha256-KKlB2tZAzyS219dkd+4Xg1PmeoSQ7HuHv+W2EumZ7OI=";
> +    };

nixpkgs doesn't support this architechture.
```suggestion
```

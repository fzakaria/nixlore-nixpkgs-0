From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 15 Mar 2026 20:33:17 +0000
Message-ID: <497090.rc2937312877@nixpkgs.nixlore.dev>
In-Reply-To: <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.patch.b9cd7502b0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2937312877
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    install -D ../Misc/QuakeSpasm_512.png "$out/share/icons/hicolor/512x512/apps/qss-m.png"
> +  '';
> +

```suggestion
```
Already done in installPhase.

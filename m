From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Mon, 10 Nov 2025 04:31:38 +0000
Message-ID: <458947.rc2508678846@nixpkgs.nixlore.dev>
In-Reply-To: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev> <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#discussion_r2508678846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    changelog = "https://github.com/cablehead/http-nu/blob/v${version}/changes/v${version}.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      cablehead
> +      cboecking
> +    ];
> +    mainProgram = "http-nu";
> +    platforms = lib.platforms.unix;

```suggestion
```

`buildRustPackage` should already handle this.

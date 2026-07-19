From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Sun, 19 Jul 2026 10:51:18 +0000
Message-ID: <521267.rc3610405531@nixpkgs.nixlore.dev>
In-Reply-To: <521267.patch.6b82c5bb3cb9@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev> <521267.patch.6b82c5bb3cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#discussion_r3610405531
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion-creds/package.nix b/pkgs/by-name/ae/aerion-creds/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "OAuth credentials shim for Aerion";
> +    homepage = "https://github.com/hkdb/aerion";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ curious ];

```suggestion
    maintainers = with lib.maintainers; [ curious ];
```

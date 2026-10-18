From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkc: init at 0.6.0
Date: Sun, 18 Oct 2026 21:36:48 +0000
Message-ID: <507538.rc4308858401@nixpkgs.nixlore.dev>
In-Reply-To: <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
References: <507538@nixpkgs.nixlore.dev> <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507538#discussion_r4308858401
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkc/package.nix b/pkgs/by-name/gk/gkc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp gkc $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A reasoning system for large knowledge bases. ";

```suggestion
    description = "Reasoning system for large knowledge bases";
```
see: https://nixos.org/manual/nixpkgs/unstable/#chap-meta

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Sat, 25 Oct 2025 08:54:13 +0000
Message-ID: <453861.rc2462673548@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2462673548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  passthru.tests = { inherit (nixosTests) tuliprox; };
> +
> +  meta = with lib; {
> +    description = "Flexible IPTV playlist processor & proxy in Rust";
> +    homepage = "https://github.com/euzu/tuliprox";
> +    changelog = "https://github.com/euzu/tuliprox/blob/develop/CHANGELOG.md";
> +    mainProgram = "tuliprox";
> +    license = with licenses; [ mit ];

```suggestion
    license = with lib.licenses; [ mit ];
```

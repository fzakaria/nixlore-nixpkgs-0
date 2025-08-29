From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-addr2line: init at 0.25.0
Date: Fri, 29 Aug 2025 22:33:20 +0000
Message-ID: <431216.rc2311483294@nixpkgs.nixlore.dev>
In-Reply-To: <431216.patch.07b697da7f30@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev> <431216.patch.07b697da7f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216#discussion_r2311483294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    description = "Cross-platform `addr2line` clone written in Rust, using `gimli`";
> +    homepage = "https://github.com/gimli-rs/addr2line";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = [ lib.maintainers.axka ];

```suggestion
    maintainers = with lib.maintainers; [ axka ];
```

nit

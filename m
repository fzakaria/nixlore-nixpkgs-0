From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superseedr: init at 0.9.29
Date: Wed, 31 Dec 2025 22:51:40 +0000
Message-ID: <475721.rc2655953352@nixpkgs.nixlore.dev>
In-Reply-To: <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
References: <475721@nixpkgs.nixlore.dev> <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475721#discussion_r2655953352
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superseedr/package.nix b/pkgs/by-name/su/superseedr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "BitTorrent Client in your Terminal ";
> +    longDescription = ''
> +      Superseedr is a modern Rust BitTorrent client featuring a high-performance terminal UI, real-time swarm observability, secure VPN-aware Docker setups, and zero manual network configuration. It is fast, privacy-oriented, and built for both desktop users and homelab/server workflows.
> +    '';
> +    homepage = "https://github.com/Jagalite/superseedr";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/Jagalite/superseedr/blob/main/Cargo.toml#L10

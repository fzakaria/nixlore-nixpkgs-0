From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Wed, 21 Jan 2026 10:11:48 +0000
Message-ID: <481313.rc2711876077@nixpkgs.nixlore.dev>
In-Reply-To: <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2711876077
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = {
> +    description = "Fast, modern traceroute with real-time TUI, per-hop stats, ASN/geo lookup, and ECMP detection";
> +    mainProgram = "ttl";
> +    homepage = "https://github.com/lance0/ttl";
> +    changelog = "https://github.com/lance0/ttl/releases/tag/v${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ vincentbernat ];
> +    license = lib.licenses.mit;

According to the repository, it is dual-licensed.
```suggestion
    license = with lib.licenses; [ mit asl20 ];
```

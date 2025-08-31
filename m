From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Sun, 31 Aug 2025 14:19:17 +0000
Message-ID: <438541.rc2312483595@nixpkgs.nixlore.dev>
In-Reply-To: <438541.r3171647819@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev> <438541.r3171647819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#discussion_r2312483595
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    {
> +      x86_64-linux = "10x000gza9hac6qs4pfihfbsvk6fwbnjhy7vwh6zdmwwbvf9ikis";
> +      aarch64-linux = "0qr12gib7j7h2dpxfbz02p2hfchdwkyb9xa5qlq9yyr4d3j4lvr8";
> +      x86_64-darwin = "0q33bdz2c2mjl1dn1rdy859kkkamd7m6mabsswjz0rb5cy1cyyd4";
> +      aarch64-darwin = "1cv6vqk2aq2rybhbl0ybpnrq3r2cxf03p4cd1572s8w3i4mq6rql";
> +    }
> +    .${system} or (throw "mado: unsupported system ${system}");
> +in

```suggestion
```

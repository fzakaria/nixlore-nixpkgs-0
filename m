From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:03:04 +0000
Message-ID: <505127.rc3279265686@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.3803757a2c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279265686
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-204bFaywOolKVNoeH/w72Ba1PYAVgQawEmlaEXgRaRY=";
> +
> +  meta = {
> +    description = "Prometheus exporter for Zyxel GS1200 switches";
> +    homepage = "https://github.com/robinelfrink/gs1200-exporter";
> +    license = lib.licenses.asl20; # adjust to your LICENSE

```suggestion
    license = lib.licenses.asl20;
```

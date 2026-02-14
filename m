From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray-exporter: init at 0.1.9
Date: Sat, 14 Feb 2026 14:25:17 +0000
Message-ID: <478936.rc2807539069@nixpkgs.nixlore.dev>
In-Reply-To: <478936.patch.f6d0e691e5b6@nixpkgs.nixlore.dev>
References: <478936@nixpkgs.nixlore.dev> <478936.patch.f6d0e691e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478936#discussion_r2807539069
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-xray-exporter/package.nix b/pkgs/by-name/pr/prometheus-xray-exporter/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-Gk+8ie18FR05b8ynZezPjo9/U6L0vcdOgqcq1ze2v48=";
> +  };
> +
> +  vendorHash = "sha256-W+iPYQBs+rAry0yKRoF4Htc8GCfh1iXhbD//KLl8Hlk=";
> +
> +  meta = with lib; {
> +    description = "Prometheus exporter for Xray daemon";
> +    homepage = "https://github.com/compassvpn/xray-exporter";

```suggestion
    homepage = "https://github.com/compassvpn/xray-exporter";
    changelog = "https://github.com/compassvpn/xray-exporter/releases/tag/v${finalAttrs.version}";
```

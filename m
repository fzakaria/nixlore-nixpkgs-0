From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] speedtest-ookla-exporter: init at 1.1.4 + nixos/prometheus-exporters: init speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 10:15:56 +0000
Message-ID: <467982.rc2592141388@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982#discussion_r2592141388
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=unknown"
> +    "-X main.date=unknown"
> +    "-X main.version=${version}"

```suggestion
    "-X main.version=${finalAttrs.version}"
```

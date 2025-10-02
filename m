From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ebpf-exporter: 2.4.2 -> 2.5.1
Date: Thu, 02 Oct 2025 14:40:11 +0000
Message-ID: <447992.rc2399067651@nixpkgs.nixlore.dev>
In-Reply-To: <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
References: <447992@nixpkgs.nixlore.dev> <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447992#discussion_r2399067651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -1,82 +1,78 @@
> [...]
> -      platforms = lib.platforms.linux;
> -    };
> -  }
> +  meta = {
> +    description = "Prometheus exporter for custom eBPF metrics";
> +    mainProgram = "ebpf_exporter";
> +    homepage = "https://github.com/cloudflare/ebpf_exporter";
> +    changelog = "https://github.com/cloudflare/ebpf_exporter/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/cloudflare/ebpf_exporter/releases/tag/${finalAttrs.src.tag}";
```

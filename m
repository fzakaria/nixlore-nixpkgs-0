From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-storagebox-exporter: Init at 0-unstable-2025-07-28
Date: Fri, 26 Sep 2025 19:28:10 +0000
Message-ID: <446387.rc2383299917@nixpkgs.nixlore.dev>
In-Reply-To: <446387.patch.ee18acafa820@nixpkgs.nixlore.dev>
References: <446387@nixpkgs.nixlore.dev> <446387.patch.ee18acafa820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446387#discussion_r2383299917
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix b/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "e03cfd5f60f7847b74de2f6f47690bc03b7c157a";
> +  };
> +
> +  vendorHash = "sha256-w2S8LWQyDLnUba7+YnTk7GhRXR/agbF5GFIeOPk8w64=";
> +
> +  meta = {
> +    description = "Prometheus exporter for Hetzner storage boxes";
> +    homepage = "https://github.com/fleaz/prometheus-storage-exporter";

This looks like a typo
```suggestion
    homepage = "https://github.com/fleaz/prometheus-storagebox-exporter";
```

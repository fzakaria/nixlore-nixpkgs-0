From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-bird-exporter: 1.4.3 -> 1.4.5
Date: Sun, 03 May 2026 13:07:01 +0000
Message-ID: <516082.rc3178152881@nixpkgs.nixlore.dev>
In-Reply-To: <516082.patch.b944d102ee67@nixpkgs.nixlore.dev>
References: <516082@nixpkgs.nixlore.dev> <516082.patch.b944d102ee67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516082#discussion_r3178152881
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
> @@ -5,18 +5,20 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "czerwonk";
>      repo = "bird_exporter";
> -    rev = version;
> -    sha256 = "sha256-aClwJ+J83iuZbfNP+Y1vKEjBULD5wh/R3TMceCccacc=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

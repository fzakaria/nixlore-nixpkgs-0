From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-copy: init at 1.6.1
Date: Sun, 01 Mar 2026 04:10:50 +0000
Message-ID: <456824.rc2868387360@nixpkgs.nixlore.dev>
In-Reply-To: <456824.patch.d794a1237fa9@nixpkgs.nixlore.dev>
References: <456824@nixpkgs.nixlore.dev> <456824.patch.d794a1237fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456824#discussion_r2868387360
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clippy-copy/package.nix b/pkgs/by-name/cl/clippy-copy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  vendorHash = "sha256-9za2KDUB4txYhJo0ezbLk6h8g6EYnxJhWWjzes+5IIg=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Version=${finalAttrs.version}"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Commit=${finalAttrs.src.tag}"
> +    "-X=github.com/neilberkman/clippy/cmd/internal/common.Date=1970-01-01T00:00:00Z"

```suggestion
  ldflags = [
    "-s"
    "-X=github.com/neilberkman/clippy/cmd/internal/common.Version=${finalAttrs.version}"
    "-X=github.com/neilberkman/clippy/cmd/internal/common.Commit=${finalAttrs.src.tag}"
    "-X=github.com/neilberkman/clippy/cmd/internal/common.Date=1970-01-01T00:00:00Z"
```

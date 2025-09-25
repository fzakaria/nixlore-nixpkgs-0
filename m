From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Thu, 25 Sep 2025 06:47:59 +0000
Message-ID: <445755.rc2377930692@nixpkgs.nixlore.dev>
In-Reply-To: <445755.patch.7db88df84f01@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev> <445755.patch.7db88df84f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#discussion_r2377930692
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuna-profiler/package.nix b/pkgs/by-name/tu/tuna-profiler/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  bootstrap-css = fetchurl {
> +    url = "https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css";
> +    sha256 = "sha256-YvdLHPgkqJ8DVUxjjnGVlMMJtNimJ6dYkowFFvp4kKs=";
> +  };
> +
> +  d3-js = fetchurl {
> +    url = "https://cdn.jsdelivr.net/npm/d3@7/dist/d3.min.js";
> +    sha256 = "sha256-8glLv2FBs1lyLE/kVOtsSw8OQswQzHr5IfwVj864ZTk=";

```suggestion
    hash = "sha256-8glLv2FBs1lyLE/kVOtsSw8OQswQzHr5IfwVj864ZTk=";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:22:13 +0000
Message-ID: <481927.rc2713060886@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713060886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  pytestFlags = [
> +    "--ignore=e2e"
> +    "--cov=admin"
> +    "--cov=backup"
> +    "--cov=base"
> +    "--cov=pdf"
> +    "--cov=users"
> +    "--cov-fail-under=100"

```suggestion
```
we don't need to copy those as their are all no-op with pytest-cov-stub.

Maybe we can remove that dep now, too?

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-tpc: init 1.0.12
Date: Sat, 28 Mar 2026 12:16:32 +0000
Message-ID: <504341.rc3004768262@nixpkgs.nixlore.dev>
In-Reply-To: <504341.patch.4b86011d1750@nixpkgs.nixlore.dev>
References: <504341@nixpkgs.nixlore.dev> <504341.patch.4b86011d1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504341#discussion_r3004768262
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-tpc/package.nix b/pkgs/by-name/go/go-tpc/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-O+zHHSjucFh8T42P/IQAA993DmskJfoo1WdO8T95I88=";
> +  };
> +
> +  vendorHash = "sha256-JInXHnHW5jfKism5OscYSJJjBBB7URYLSVpo4EJ/HAs=";
> +
> +  ldflags = [
> +    "-X 'main.version=${version}'"

```suggestion
    "-s"
    "-w"
    "-X 'main.version=${version}'"
```

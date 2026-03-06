From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsanalyzer: init at 0.2.2
Date: Fri, 06 Mar 2026 17:18:41 +0000
Message-ID: <497209.rc2896936419@nixpkgs.nixlore.dev>
In-Reply-To: <497209.patch.322c6ae459b6@nixpkgs.nixlore.dev>
References: <497209@nixpkgs.nixlore.dev> <497209.patch.322c6ae459b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497209#discussion_r2896936419
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsanalyzer/package.nix b/pkgs/by-name/tl/tlsanalyzer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-JrQqsDeucekAIc4gXGF5F2iq5UlHG3o6b43zwMdkzTs=";
> +  };
> +
> +  vendorHash = "sha256-CPdAinTb3Yd7dPvDiTHrKk/xeJnO0aAYETWMkf34yWI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
    "-s"
```

`-s` implies `-w` as of [Go 1.22](https://go.dev/doc/go1.22#linker)

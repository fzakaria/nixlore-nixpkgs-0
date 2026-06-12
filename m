From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] varlpenis: init at 3.0.4
Date: Fri, 12 Jun 2026 10:51:05 +0000
Message-ID: <530893.rc3402752173@nixpkgs.nixlore.dev>
In-Reply-To: <530893.patch.6666a3c80c3e@nixpkgs.nixlore.dev>
References: <530893@nixpkgs.nixlore.dev> <530893.patch.6666a3c80c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530893#discussion_r3402752173
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/varlpenis/package.nix b/pkgs/by-name/va/varlpenis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "ssterling";
> +    repo = "varlpenis";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

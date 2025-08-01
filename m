From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmm: init at 0.3.0
Date: Fri, 01 Aug 2025 03:41:57 +0000
Message-ID: <429426.rc2246831150@nixpkgs.nixlore.dev>
In-Reply-To: <429426.patch.0bb7d3c0da54@nixpkgs.nixlore.dev>
References: <429426@nixpkgs.nixlore.dev> <429426.patch.0bb7d3c0da54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429426#discussion_r2246831150
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmm/package.nix b/pkgs/by-name/bm/bmm/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/dhth/bmm";
> +    description = "Get to your bookmarks in a flash";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      faukah
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ faukah ];
```

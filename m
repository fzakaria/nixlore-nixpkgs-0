From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-go: init at 1.8.4
Date: Sun, 18 Jan 2026 09:52:49 +0000
Message-ID: <481239.rc2702270299@nixpkgs.nixlore.dev>
In-Reply-To: <481239.patch.00e892c945b9@nixpkgs.nixlore.dev>
References: <481239@nixpkgs.nixlore.dev> <481239.patch.00e892c945b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481239#discussion_r2702270299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiki-go/package.nix b/pkgs/by-name/wi/wiki-go/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A modern, feature-rich, databaseless flat-file wiki platform built with Go";

```suggestion
    description = "Modern, feature-rich, databaseless flat-file wiki platform built with Go";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

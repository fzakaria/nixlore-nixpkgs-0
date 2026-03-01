From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: init at 0.11.0
Date: Sun, 01 Mar 2026 08:39:06 +0000
Message-ID: <495431.rc2868659961@nixpkgs.nixlore.dev>
In-Reply-To: <495431.patch.19ea16891857@nixpkgs.nixlore.dev>
References: <495431@nixpkgs.nixlore.dev> <495431.patch.19ea16891857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495431#discussion_r2868659961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-w"
> +    "-X github.com/steipete/gogcli/internal/cmd.version=v${finalAttrs.version}"
> +    "-X github.com/steipete/gogcli/internal/cmd.commit=${finalAttrs.src.rev}"
> +    "-X github.com/steipete/gogcli/internal/cmd.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  meta = {
> +    description = "A CLI tool for interacting with Google APIs (Gmail, Calendar, Drive, and more)";

```suggestion
    description = "CLI tool for interacting with Google APIs (Gmail, Calendar, Drive, and more)";
```

From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.drag: init at 0-unstable-2025-08-29
Date: Fri, 06 Feb 2026 02:39:36 +0000
Message-ID: <487240.rc2771987366@nixpkgs.nixlore.dev>
In-Reply-To: <487240.patch.353f7cdf141d@nixpkgs.nixlore.dev>
References: <487240@nixpkgs.nixlore.dev> <487240.patch.353f7cdf141d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487240#discussion_r2771987366
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/drag/default.nix b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "Joao-Queiroga";
> +    repo = "drag.yazi";
> +    rev = "27606689cb82c56a19c052a7b7935cd9b1466bab";
> +    hash = "sha256-ITkZjpwWXni4tQpDhUiVvtPrEkAo6RISgCH594NgpYE=";
> +  };
> +
> +  meta = {
> +    description = "A yazi plugin to drag and drop files using ripdrag";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
    description = "Yazi plugin to drag and drop files using ripdrag";
```

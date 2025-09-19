From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whdd: init at 3.1
Date: Fri, 19 Sep 2025 17:27:32 +0000
Message-ID: <444288.rc2363817272@nixpkgs.nixlore.dev>
In-Reply-To: <444288.patch.46f3f602a58e@nixpkgs.nixlore.dev>
References: <444288@nixpkgs.nixlore.dev> <444288.patch.46f3f602a58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444288#discussion_r2363817272
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whdd/package.nix b/pkgs/by-name/wh/whdd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-cwaWI3dvjaOgBRlJcxioFb9Xjdv45XmQ71EgCvuArdo=";
> +  };
> +
> +  buildInputs = [
> +    dialog
> +    ncurses
> +  ];
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [
    makeWrapper
    pkg-config
  ];
```

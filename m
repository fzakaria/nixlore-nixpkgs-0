From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: fix matrix for azban
Date: Mon, 30 Mar 2026 00:07:26 +0000
Message-ID: <504846.rc3006995446@nixpkgs.nixlore.dev>
In-Reply-To: <504846.patch.9191694d5636@nixpkgs.nixlore.dev>
References: <504846@nixpkgs.nixlore.dev> <504846.patch.9191694d5636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504846#discussion_r3006995446
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2809,7 +2809,7 @@
>    };
>    azban = {
>      name = "azban";
> -    matrix = "azban@matrix.org";
> +    matrix = "@azban@matrix.org";

```suggestion
    matrix = "@azban:matrix.org";
```

?

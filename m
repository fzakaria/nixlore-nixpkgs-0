From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] twenty: init at 2.65.0
Date: Mon, 26 Oct 2026 23:33:29 +0000
Message-ID: <578427.rc4383635503@nixpkgs.nixlore.dev>
In-Reply-To: <578427.patch.465eb593615a@nixpkgs.nixlore.dev>
References: <578427@nixpkgs.nixlore.dev> <578427.patch.465eb593615a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578427#discussion_r4383635503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +    # > If you self-host the free edition of Twenty, your use of the
> +    # > software is governed by its open-source licenses, not by
> +    # > these Terms; only your use of the Site and of any services
> +    # > we provide to you (such as license keys or support) is covered here.
> +    license = [
> +      lib.licenses.agpl3Only
> +      lib.licenses.mit
> +    ];

```suggestion
    license = with lib.licenses; AND [
      agpl3Only
      mit
    ];
```

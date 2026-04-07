From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 07 Apr 2026 00:59:09 +0000
Message-ID: <498415.rc3042374595@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3042374595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  optional-dependencies = with python3.pkgs; {
> +    dev = [
> +      pytest
> +    ];
> +  };
> +

```suggestion
```
we wouldn't want to use that in nixpkgs anyhow, as we have pytestCheckHook

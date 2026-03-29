From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Sun, 29 Mar 2026 20:23:58 +0000
Message-ID: <504152.rc3006725581@nixpkgs.nixlore.dev>
In-Reply-To: <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev> <504152.patch.3b929e2577c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#discussion_r3006725581
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow5/package.nix b/pkgs/by-name/fl/flow5/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "techwinder";
> +    repo = "flow5";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "5NtYRIthJleYMHy0ZZt0TmCm0tNUqmMnmDd6PzIp6Ns=";
> +  };
> +
> +  env.LC_ALL = "C.UTF-8";
> +

```suggestion

    strictDeps = true;

```

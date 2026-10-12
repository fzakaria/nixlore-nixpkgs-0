From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Mon, 12 Oct 2026 05:32:07 +0000
Message-ID: <555011.rc4244932906@nixpkgs.nixlore.dev>
In-Reply-To: <555011.patch.3ba849776eb0@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.patch.3ba849776eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r4244932906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
> @@ -0,0 +1,13 @@
> +import ./generic.nix {
> +  version = "7.2.3";

```suggestion
  version = "7.2.4";
```
was released on August 21

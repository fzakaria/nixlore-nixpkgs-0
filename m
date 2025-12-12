From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: extend documentation on package maintenance
Date: Fri, 12 Dec 2025 16:52:15 +0000
Message-ID: <469653.rc2614931032@nixpkgs.nixlore.dev>
In-Reply-To: <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
References: <469653@nixpkgs.nixlore.dev> <469653.patch.e02d79df35a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469653#discussion_r2614931032
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
> @@ -16,27 +16,116 @@ version skew policy.
> [...]
>  > upgrade agent nodes.
>  
> -## Release Channels
> +## Release Maintenance
> +
> +This section describes how new RKE2 releases are published in nixpkgs.
> +
> +Before contributing new RKE2 packages or update existing packages, make sure that

```suggestion
Before contributing new RKE2 packages or updating existing packages, make sure that
```

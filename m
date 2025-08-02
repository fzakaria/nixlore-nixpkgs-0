From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: 3.4.28 -> 3.4.37
Date: Sat, 02 Aug 2025 17:12:39 +0000
Message-ID: <430420.rc2249326303@nixpkgs.nixlore.dev>
In-Reply-To: <430420.patch.4201d698d30f@nixpkgs.nixlore.dev>
References: <430420@nixpkgs.nixlore.dev> <430420.patch.4201d698d30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430420#discussion_r2249326303
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_4/default.nix b/pkgs/servers/etcd/3_4/default.nix
> @@ -6,33 +6,41 @@
> [...]
>      repo = "etcd";
>      rev = "v${version}";
> -    hash = "sha256-M0iD05Wk3pC56kGKeIb0bfMUpy9idMKin0+DYhBo/cw=";
> +    hash = "sha256-PZ+8hlxSwayR1yvjHmStMDur9e1uc2s+YB8qdz+42mA=";
>    };
>  
> -  vendorHash = "sha256-DbDIz/cbXqYHaGqNqP+wYpuiaFiZYElRXmQwBXnCbMk=";
> +  proxyVendor = true;

```suggestion
  proxyVendor = true;
```
This was necessary.

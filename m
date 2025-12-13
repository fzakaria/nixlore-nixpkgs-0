From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmccid: 5.0.11 -> 5.0.35
Date: Sat, 13 Dec 2025 00:30:17 +0000
Message-ID: <448234.rc2615902193@nixpkgs.nixlore.dev>
In-Reply-To: <448234.patch.1438ff7e5fc7@nixpkgs.nixlore.dev>
References: <448234@nixpkgs.nixlore.dev> <448234.patch.1438ff7e5fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448234#discussion_r2615902193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmccid/package.nix b/pkgs/by-name/sc/scmccid/package.nix
> @@ -8,45 +8,52 @@
>  
>  assert stdenv ? cc && stdenv.cc.libc != null;

```suggestion
```

that should never be false

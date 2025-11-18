From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Tue, 18 Nov 2025 23:23:30 +0000
Message-ID: <462886.rc2539932652@nixpkgs.nixlore.dev>
In-Reply-To: <462886.patch.10739916efa2@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev> <462886.patch.10739916efa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#discussion_r2539932652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "A fast HTML renderer implemented as a pure C99 library with no outside dependencies";

```suggestion
    description = "HTML renderer implemented as a pure C99 library with no outside dependencies";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

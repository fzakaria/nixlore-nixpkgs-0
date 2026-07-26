From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayu-theme-gtk: fix version scheme
Date: Sun, 26 Jul 2026 01:15:20 +0000
Message-ID: <542402.rc3651419491@nixpkgs.nixlore.dev>
In-Reply-To: <542402.patch.fc8e5a02baf3@nixpkgs.nixlore.dev>
References: <542402@nixpkgs.nixlore.dev> <542402.patch.fc8e5a02baf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542402#discussion_r3651419491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayu-theme-gtk/package.nix b/pkgs/by-name/ay/ayu-theme-gtk/package.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ayu-theme-gtk";
> -  version = "unstable-2017-05-12";
> +  version = "0-unstable-2017-05-12";

```suggestion
  version = "20170302-unstable-2017-05-12";
```

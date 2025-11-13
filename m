From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop more reiserfs
Date: Thu, 13 Nov 2025 16:36:42 +0000
Message-ID: <461260.rc2524161391@nixpkgs.nixlore.dev>
In-Reply-To: <461260.patch.8f8e74fd27e7@nixpkgs.nixlore.dev>
References: <461260@nixpkgs.nixlore.dev> <461260.patch.8f8e74fd27e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461260#discussion_r2524161391
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1336,6 +1334,7 @@ mapAliases {
>    rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
>    rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
>    react-static = throw "'react-static' has been removed due to lack of maintainance upstream"; # Added 2025-11-04
> +  reiserfsprogs = thrwo "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13

```suggestion
  reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
```

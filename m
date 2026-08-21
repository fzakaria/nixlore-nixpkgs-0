From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Fri, 21 Aug 2026 19:38:08 +0000
Message-ID: <543024.rc3833142885@nixpkgs.nixlore.dev>
In-Reply-To: <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3833142885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    repo = "tinyMediaManager";
> +    tag = "tinyMediaManager-${version}";
> +    hash = "sha256-chvr+EvZO84ln6YmHxtVSrxXXf9G7xlmJGSyzS/ItfQ=";
> +  };
> +  # patch file to fix maven not explicit dependency version
> +  patches = [
> +    ./patch-file.patch
> +  ];

```suggestion
  # Fix maven not explicit dependency version
  patches = [
    ./patch-file.patch
  ];

```

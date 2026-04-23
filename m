From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Thu, 23 Apr 2026 20:54:08 +0000
Message-ID: <512872.rc3133759933@nixpkgs.nixlore.dev>
In-Reply-To: <512872.r4165886548@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev> <512872.r4165886548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#discussion_r3133759933
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
> @@ -13,21 +13,21 @@
> [...]
>      owner = "sibson";
>      repo = "vncdotool";
>      tag = "v${version}";
> -    hash = "sha256-QrD6z/g85FwaZCJ1PRn8CBKCOQcbVjQ9g0NpPIxguqk=";
> +    hash = "sha256-CXxuaAi/B7NiGp1dhhe7iBw0qOdPfsKg7zMMwavGCW8=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```

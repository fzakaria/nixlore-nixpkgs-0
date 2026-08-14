From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Fri, 14 Aug 2026 14:38:40 +0000
Message-ID: <521460.rc3784661181@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3381477262@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3381477262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3784661181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    flac
> +    libxslt
> +    stdenv.cc.cc.lib
> +  ]
> +  ++ electron_42.buildInputs;
> +
> +  postPatch = ''
> +    [ ... ]

```suggestion
```
I mean that 😅

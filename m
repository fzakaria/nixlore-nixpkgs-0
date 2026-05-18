From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spotdl: 4.4.4 -> 4.5.0
Date: Mon, 18 May 2026 16:03:55 +0000
Message-ID: <521452.rc3260335156@nixpkgs.nixlore.dev>
In-Reply-To: <521452.patch.9ffdbb9971e3@nixpkgs.nixlore.dev>
References: <521452@nixpkgs.nixlore.dev> <521452.patch.9ffdbb9971e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521452#discussion_r3260335156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spotapi/default.nix b/pkgs/development/python-modules/spotapi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pyotp
> +    readerwriterlock
> +    requests
> +    tls-client
> +    typing-extensions
> +    validators
> +  ]
> +  # optional dependecnies are always imported

```suggestion
  # optional dependencies are always imported
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] email-oauth2-proxy: init at 2025-10-04
Date: Tue, 14 Apr 2026 12:21:52 +0000
Message-ID: <499765.rc3079371297@nixpkgs.nixlore.dev>
In-Reply-To: <499765.patch.bf968291ba1b@nixpkgs.nixlore.dev>
References: <499765@nixpkgs.nixlore.dev> <499765.patch.bf968291ba1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499765#discussion_r3079371297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/email-oauth2-proxy/package.nix b/pkgs/by-name/em/email-oauth2-proxy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    python3Packages.pyjwt
> +    # GUI dependencies
> +    python3Packages.packaging
> +    python3Packages.pillow
> +    python3Packages.pystray
> +    python3Packages.pywebview
> +    python3Packages.timeago
> +  ];

```suggestion
  dependencies = with python3Packages; [
    cryptography
    prompt-toolkit
    pyasyncore
    pyjwt
    # GUI dependencies
    packaging
    pillow
    pystray
    pywebview
    timeago
  ];
```

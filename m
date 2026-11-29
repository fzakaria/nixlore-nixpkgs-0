From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sun, 29 Nov 2026 09:31:41 +0000
Message-ID: <568903.rc4730834295@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4730834295
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    mpv
> +    libvlc
> +    tesseract4
> +    libGL
> +    libxcursor
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
